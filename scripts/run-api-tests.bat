
@echo off

echo ======================================
echo       API AUTOMATION EXECUTION
echo ======================================

call npx newman run "collections\Data Driven API Testing.json" -d "test-data\loginData.json" -r cli,htmlextra --reporter-htmlextra-export "reports\api-test-report.html"

IF %ERRORLEVEL% NEQ 0 (
    echo API TEST EXECUTION FAILED
    exit /b 1
)

echo API TEST EXECUTION PASSED
exit /b 0
