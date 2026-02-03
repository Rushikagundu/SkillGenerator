import os
import sys

def create_framework(domain_name):
    # Normalize domain name
    clean_domain = domain_name.split("//")[-1].split("/")[0].replace("www.", "")
    project_name = f"{clean_domain.split('.')[0].capitalize()}Tests"
    base_dir = project_name
    
    folders = [
        "Pages",
        "Tests",
        "Drivers",
        "Utilities"
    ]
    
    for folder in folders:
        os.makedirs(os.path.join(base_dir, folder), exist_ok=True)
        
    # 1. Create .csproj
    csproj_content = f"""<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
    <IsPackable>false</IsPackable>
  </PropertyGroup>

  <ItemGroup>
    <PackageReference Include="Microsoft.NET.Test.Sdk" Version="17.8.0" />
    <PackageReference Include="NUnit" Version="3.14.0" />
    <PackageReference Include="NUnit3TestAdapter" Version="4.5.0" />
    <PackageReference Include="Selenium.WebDriver" Version="4.16.2" />
    <PackageReference Include="Selenium.WebDriver.ChromeDriver" Version="120.0.6099.10900" />
    <PackageReference Include="ExtentReports" Version="5.0.1" />
  </ItemGroup>
</Project>
"""
    with open(os.path.join(base_dir, f"{project_name}.csproj"), "w") as f:
        f.write(csproj_content)

    # 2. Create BasePage.cs
    base_page = f"""using OpenQA.Selenium;
using OpenQA.Selenium.Support.UI;

namespace {project_name}.Pages;

public abstract class BasePage
{{
    protected IWebDriver Driver;
    protected WebDriverWait Wait;

    protected BasePage(IWebDriver driver)
    {{
        Driver = driver;
        Wait = new WebDriverWait(driver, TimeSpan.FromSeconds(10));
    }}
}}
"""
    with open(os.path.join(base_dir, "Pages", "BasePage.cs"), "w") as f:
        f.write(base_page)

    # 3. Create Custom Report Helper
    report_helper = f"""using AventStack.ExtentReports;
using AventStack.ExtentReports.Reporter;

namespace {project_name}.Utilities;

public static class ExtentReportHelper
{{
    private static ExtentReports? _extent;
    private static ExtentTest? _test;

    public static void InitializeReport()
    {{
        var sparkReporter = new ExtentSparkReporter("TestReport.html");
        _extent = new ExtentReports();
        _extent.AttachReporter(sparkReporter);
    }}

    public static void CreateTest(string testName) => _test = _extent?.CreateTest(testName);
    
    public static void LogStatus(Status status, string message) => _test?.Log(status, message);

    public static void FlushReport() => _extent?.Flush();
}}
"""
    with open(os.path.join(base_dir, "Utilities", "ExtentReportHelper.cs"), "w") as f:
        f.write(report_helper)

    # 4. Create BaseTest.cs
    base_test = f"""using NUnit.Framework;
using OpenQA.Selenium;
using OpenQA.Selenium.Chrome;
using {project_name}.Utilities;
using AventStack.ExtentReports;

namespace {project_name}.Tests;

[TestFixture]
public abstract class BaseTest
{{
    protected IWebDriver Driver = null!;

    [OneTimeSetUp]
    public void GlobalSetup() => ExtentReportHelper.InitializeReport();

    [SetUp]
    public void Setup()
    {{
        Driver = new ChromeDriver();
        Driver.Manage().Window.Maximize();
        ExtentReportHelper.CreateTest(TestContext.CurrentContext.Test.Name);
    }}

    [TearDown]
    public void Teardown()
    {{
        var status = TestContext.CurrentContext.Result.Outcome.Status == NUnit.Framework.Interfaces.TestStatus.Passed 
            ? Status.Pass : Status.Fail;
        ExtentReportHelper.LogStatus(status, "Test finished with status: " + status);
        Driver.Quit();
    }}

    [OneTimeTearDown]
    public void GlobalTeardown() => ExtentReportHelper.FlushReport();
}}
"""
    with open(os.path.join(base_dir, "Tests", "BaseTest.cs"), "w") as f:
        f.write(base_test)

    # 5. Create LoginPage.cs (Sample)
    login_page = f"""using OpenQA.Selenium;

namespace {project_name}.Pages;

public class LoginPage : BasePage
{{
    public LoginPage(IWebDriver driver) : base(driver) {{ }}

    public void Navigate(string url) => Driver.Navigate().GoToUrl(url);
}}
"""
    with open(os.path.join(base_dir, "Pages", "LoginPage.cs"), "w") as f:
        f.write(login_page)

    # 6. Create Sample Test
    sample_test = f"""using {project_name}.Pages;
using NUnit.Framework;

namespace {project_name}.Tests;

public class LoginTests : BaseTest
{{
    [Test]
    public void VerifyHomePageLoad()
    {{
        var loginPage = new LoginPage(Driver);
        loginPage.Navigate("https://{domain_name}");
        Assert.That(Driver.Title, Is.Not.Null.Or.Empty);
    }}
}}
"""
    with open(os.path.join(base_dir, "Tests", "LoginTests.cs"), "w") as f:
        f.write(sample_test)

    print(f"Successfully scaffolded {project_name} at {os.path.abspath(base_dir)}")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python scaffold_framework.py [domain_name]")
    else:
        create_framework(sys.argv[1])
