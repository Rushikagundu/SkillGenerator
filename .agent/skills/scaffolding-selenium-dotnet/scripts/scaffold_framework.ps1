param (
    [string]$DomainName
)

if (-not $DomainName) {
    Write-Host "Usage: .\scaffold_framework.ps1 -DomainName 'amazon.com'" -ForegroundColor Red
    exit 1
}

# Normalize domain name
$CleanDomain = $DomainName -replace "https?://", "" -replace "www\.", ""
$ProjectName = ([char]::ToUpper($CleanDomain.Split('.')[0][0]) + $CleanDomain.Split('.')[0].Substring(1)) + "Tests"
$BaseDir = $ProjectName

$Folders = @("Pages", "Tests", "Drivers", "Utilities")

foreach ($Folder in $Folders) {
    New-Item -ItemType Directory -Path (Join-Path $BaseDir $Folder) -Force | Out-Null
}

# 1. Create .csproj
$CsprojContent = @"
<Project Sdk="Microsoft.NET.Sdk">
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
"@

Set-Content -Path (Join-Path $BaseDir "$ProjectName.csproj") -Value $CsprojContent

# 2. Create BasePage.cs
$BasePage = @"
using OpenQA.Selenium;
using OpenQA.Selenium.Support.UI;

namespace $ProjectName.Pages;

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
"@

Set-Content -Path (Join-Path $BaseDir "Pages\BasePage.cs") -Value $BasePage

# 3. Create Custom Report Helper
$ReportHelper = @"
using AventStack.ExtentReports;
using AventStack.ExtentReports.Reporter;

namespace $ProjectName.Utilities;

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
"@

Set-Content -Path (Join-Path $BaseDir "Utilities\ExtentReportHelper.cs") -Value $ReportHelper

# 4. Create BaseTest.cs
$BaseTest = @"
using NUnit.Framework;
using OpenQA.Selenium;
using OpenQA.Selenium.Chrome;
using $ProjectName.Utilities;
using AventStack.ExtentReports;

namespace $ProjectName.Tests;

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
"@

Set-Content -Path (Join-Path $BaseDir "Tests\BaseTest.cs") -Value $BaseTest

# 5. Create LoginPage.cs (Sample)
$LoginPage = @"
using OpenQA.Selenium;

namespace $ProjectName.Pages;

public class LoginPage : BasePage
{{
    public LoginPage(IWebDriver driver) : base(driver) {{ }}

    public void Navigate(string url) => Driver.Navigate().GoToUrl(url);
}}
"@

Set-Content -Path (Join-Path $BaseDir "Pages\LoginPage.cs") -Value $LoginPage

# 6. Create Sample Test
$SampleTest = @"
using $ProjectName.Pages;
using NUnit.Framework;

namespace $ProjectName.Tests;

public class LoginTests : BaseTest
{{
    [Test]
    public void VerifyHomePageLoad()
    {{
        var loginPage = new LoginPage(Driver);
        loginPage.Navigate("https://$DomainName");
        Assert.That(Driver.Title, Is.Not.Null.Or.Empty);
    }}
}}
"@

Set-Content -Path (Join-Path $BaseDir "Tests\LoginTests.cs") -Value $SampleTest

Write-Host "Successfully scaffolded $ProjectName at $(Get-Location)\$BaseDir" -ForegroundColor Green
