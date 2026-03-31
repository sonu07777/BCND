param()

$serverRoot = 'c:\Users\sonus\OneDrive\Desktop\my-app\server'

function Stub {
    param([string]$path, [string]$ns, [string]$name)
    $dir = Split-Path $path
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $content = "namespace $ns;`r`n`r`n/// <summary>$name - stub (mirror of TotalTimePay).</summary>`r`npublic class $name`r`n{`r`n    // TODO: Add properties`r`n}`r`n"
    Set-Content -Path $path -Value $content -Encoding UTF8
}

# ─── Models root ─────────────────────────────────────────────
$rootModels = @(
    'ApplicationUser','Attendance','AttendanceRequest','ActivityTracking','ApplicationApiKey',
    'CabRequest','CallLog','CameraTempLog','CameraTrackingCalculation','CameraTrackingLog',
    'Company','DashAdminViewModel','DashAttendanceViewModel','DashHRViewModel','DashPayrollViewModel',
    'Email','EmpAttendanceViewModel','EmployeePanelDashboardViewModel','EmployeeTemp','FilesViewModel',
    'LeaveApplication','Meeting','Notification','NotificationViewModel','PaySlipViewModel',
    'PayrollPayment','Performance','PostAccounts','ReportsViewModel','Resume','RfidLog',
    'Suggestion','TDSDeclaration','TodoList','TodoReminder','UserAccount','UserFiles','UserLog',
    'WebsiteQuery','ActingOfficeResponseViewModel','CapEmployeeViewModel'
)
foreach ($m in $rootModels) {
    Stub -path "$serverRoot\Models\$m.cs" -ns 'JagganathMotors.Models' -name $m
}

# ─── Models/EmployeeModels ────────────────────────────────────
$empModels = @(
    'Employee','ECamData','EDepartment','EDocument','EJoin','ELeaveBalance',
    'ELetter','EProject','ESalary','ETeam','ETimeSchedule','ETransportation'
)
foreach ($m in $empModels) {
    Stub -path "$serverRoot\Models\EmployeeModels\$m.cs" -ns 'JagganathMotors.Models.EmployeeModels' -name $m
}

# ─── Models/Settings ─────────────────────────────────────────
$settingsModels = @(
    'AlertAndNotification','Camera','Campaign','Department','Designation','DocumentType',
    'Domain','EmailConfiguration','Experience','FeedbackCategory','FestivalSchedule','Holiday',
    'LeaveType','LetterTemplate','Level','LoanType','MeetingPlace','NotificationConfiguration',
    'OffBoardingTask','Policy','Project','Qualification','RemoteAttendance','ReviewType',
    'SalaryComponent','SalaryTemp','Shift','Team','TeamRoles','TrackingZone','UserPermission','Zone'
)
foreach ($m in $settingsModels) {
    Stub -path "$serverRoot\Models\Settings\$m.cs" -ns 'JagganathMotors.Models.Settings' -name $m
}

# ─── Models/Payroll ──────────────────────────────────────────
$payrollModels = @('Payroll','IncentiveSheet','Loan','Reimbursement')
foreach ($m in $payrollModels) {
    Stub -path "$serverRoot\Models\Payroll\$m.cs" -ns 'JagganathMotors.Models.Payroll' -name $m
}

# ─── Models/Invoices ─────────────────────────────────────────
$invoiceModels = @('Client','Invoice','PurchaseOrder','Service')
foreach ($m in $invoiceModels) {
    Stub -path "$serverRoot\Models\Invoices\$m.cs" -ns 'JagganathMotors.Models.Invoices' -name $m
}

# ─── Models/Application ──────────────────────────────────────
Stub -path "$serverRoot\Models\Application\AppAdminViewModel.cs"    -ns 'JagganathMotors.Models.Application' -name 'AppAdminViewModel'
Stub -path "$serverRoot\Models\Application\AppEmployeeViewModel.cs" -ns 'JagganathMotors.Models.Application' -name 'AppEmployeeViewModel'

# ─── Models/ViewModels ───────────────────────────────────────
Stub -path "$serverRoot\Models\ViewModels\AttNotificationViewModel.cs" -ns 'JagganathMotors.Models.ViewModels' -name 'AttNotificationViewModel'

# ─── Models/SuperAdminModels/Settings (empty placeholder) ────
New-Item -ItemType Directory -Force -Path "$serverRoot\Models\SuperAdminModels\Settings" | Out-Null
".gitkeep" | Set-Content "$serverRoot\Models\SuperAdminModels\Settings\.gitkeep"

# ─── Services ────────────────────────────────────────────────
$services = @(
    'EmailSender','FirebaseNotificationService','IPLocationService','CronJobService',
    'MyScopedService','NotificationHub','CapsitechInventoryService','ChangeDateJobScheduler',
    'DailyMorningJobSchedular','DailyTwoPmJobScheduler','EveryThreeHoursJobScheduler',
    'CameraLogsCalculationJob','CameraLogsConvertJob'
)
foreach ($s in $services) {
    Stub -path "$serverRoot\Services\$s.cs" -ns 'JagganathMotors.Services' -name $s
}

# ─── Services/TodoReminderService ────────────────────────────
Stub -path "$serverRoot\Services\TodoReminderService\CronJobScheduler.cs"          -ns 'JagganathMotors.Services.TodoReminderService' -name 'CronJobScheduler'
Stub -path "$serverRoot\Services\TodoReminderService\DynamicCronJobHostedService.cs" -ns 'JagganathMotors.Services.TodoReminderService' -name 'DynamicCronJobHostedService'
Stub -path "$serverRoot\Services\TodoReminderService\DynamicCronJobService.cs"     -ns 'JagganathMotors.Services.TodoReminderService'  -name 'DynamicCronJobService'

# ─── Data ─────────────────────────────────────────────────────
Stub -path "$serverRoot\Data\AddressModel.cs"          -ns 'JagganathMotors.Data' -name 'AddressModel'
Stub -path "$serverRoot\Data\NameModel.cs"             -ns 'JagganathMotors.Data' -name 'NameModel'
Stub -path "$serverRoot\Data\RecordBase.cs"            -ns 'JagganathMotors.Data' -name 'RecordBase'
Stub -path "$serverRoot\Data\SearchResultItemBase.cs"  -ns 'JagganathMotors.Data' -name 'SearchResultItemBase'

# ─── Identity ─────────────────────────────────────────────────
Stub -path "$serverRoot\Identity\ApiKeyAuthenticationHandler.cs"  -ns 'JagganathMotors.Identity' -name 'ApiKeyAuthenticationHandler'
Stub -path "$serverRoot\Identity\ApplicationSignInManager.cs"     -ns 'JagganathMotors.Identity' -name 'ApplicationSignInManager'

# ─── Common ───────────────────────────────────────────────────
Stub -path "$serverRoot\Common\ApiControllerBase.cs" -ns 'JagganathMotors.Common' -name 'ApiControllerBase'
New-Item -ItemType Directory -Force -Path "$serverRoot\Common\Attributes" | Out-Null
".gitkeep" | Set-Content "$serverRoot\Common\Attributes\.gitkeep"

# ─── Extension ────────────────────────────────────────────────
Stub -path "$serverRoot\Extension\EncryptionHelper.cs"      -ns 'JagganathMotors.Extension' -name 'EncryptionHelper'
Stub -path "$serverRoot\Extension\IIdentityExtensions.cs"   -ns 'JagganathMotors.Extension' -name 'IIdentityExtensions'
Stub -path "$serverRoot\Extension\UrlHelperExtensions.cs"   -ns 'JagganathMotors.Extension' -name 'UrlHelperExtensions'

# ─── Permissions ──────────────────────────────────────────────
Stub -path "$serverRoot\Permissions\AuthorizePermissions.cs" -ns 'JagganathMotors.Permissions' -name 'AuthorizePermissions'

# ─── Empty stub folders ───────────────────────────────────────
foreach ($folder in @('ExcelUtility','PdfUtility','References','Pages','Views')) {
    New-Item -ItemType Directory -Force -Path "$serverRoot\$folder" | Out-Null
    ".gitkeep" | Set-Content "$serverRoot\$folder\.gitkeep"
}

Write-Host "All stubs created successfully!"
