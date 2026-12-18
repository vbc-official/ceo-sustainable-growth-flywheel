<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-sustainable-growth-flywheel.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-sustainable-growth-flywheel'
)

$ErrorActionPreference = 'Stop'
$SkillId = '500'
$SkillSlug = 'ceo-sustainable-growth-flywheel'
$RepoUrl = 'https://github.com/vbc-official/ceo-sustainable-growth-flywheel.git'

$RequiredInputs = @(
    @{ Field = 'Dữ liệu tăng trưởng 24 tháng qua'; Detail = 'Các nguồn mang lại khách hàng hiệu quả nhất (Organic, Referral, Ads, Đối tác) và chi phí tương ứng.' },
    @{ Field = 'Yếu tố khiến khách hàng yêu thích nhất'; Detail = 'Lý do thực sự khiến khách hàng cũ mua lại nhiều lần và giới thiệu bạn bè.' },
    @{ Field = 'Điểm nghẽn (Bottleneck) lớn nhất'; Detail = 'Khâu nào đang làm chậm tốc độ phục vụ khách hàng hoặc làm rơi rụng khách hàng nhiều nhất.' },
    @{ Field = 'Lợi thế quy mô tiềm năng'; Detail = 'Khi công ty lớn lên gấp 3 lần, yếu tố nào sẽ tự động rẻ hơn, nhanh hơn hoặc tốt hơn.' }
)
$Checklist = @(
    'Sơ đồ Bánh đà tăng trưởng (Growth Flywheel) 4-6 mắt xích đặc thù của doanh nghiệp.',
    'Bảng chỉ số đo lường từng mắt xích (Flywheel Metrics) và Danh sách Lực cản cần xóa bỏ.',
    'Bản đồ liên kết giữa Bánh đà tăng trưởng với OGSM/OKR quý tới.',
    'Báo cáo theo dõi tỷ trọng tăng trưởng tự nhiên (Organic & Referral Ratio) qua các quý.'
)

$WorkflowSteps = @(
    @{ Step = 'Giải mã chuỗi nhân quả từ các thành công lớn nhất trong quá khứ'; Actions = @('Liệt kê 5-7 bước ngoặt tăng trưởng tốt nhất công ty từng đạt được và truy ngược lại xem điều gì đã kích hoạt chúng.', 'Tìm ra chuỗi nhân quả tất yếu (Nếu làm tốt A -> Tự động dẫn tới B -> Thúc đẩy C -> Quay lại làm mạnh hơn A).') },
    @{ Step = 'Vẽ Bánh đà tăng trưởng 4-6 mắt xích khép kín'; Actions = @('Thiết kế vòng tròn gồm 4-6 mắt xích liên hoàn, rõ ràng và mang tính đặc thù của doanh nghiệp (ví dụ: Trải nghiệm khách hàng xuất sắc -> Khách hàng giới thiệu & Mua lại cao -> Tăng quy mô & Doanh thu -> Tái đầu tư giảm chi phí/nâng chất lượng sản phẩm -> Trải nghiệm càng xuất sắc hơn).', 'Kiểm tra tính khép kín: mắt xích cuối cùng phải trực tiếp tạo ra động lực cho mắt xích đầu tiên mà không cần bơm tiền bên ngoài vô hạn.') },
    @{ Step = 'Xác định Chỉ số đo tốc độ từng mắt xích và Lực cản (Friction)'; Actions = @('Gắn 01 chỉ số đo lường cốt lõi cho mỗi mắt xích trên bánh đà (ví dụ: NPS, Tỷ lệ giới thiệu, Biên lợi nhuận tái đầu tư, Tốc độ giao hàng).', 'Tìm ra 2-3 ''lực ma sát'' lớn nhất đang hãm tốc độ quay của bánh đà (ví dụ: quy trình onboarding rườm rà, tỷ lệ lỗi sản phẩm cao, thanh toán phức tạp) để tập trung gỡ bỏ.') },
    @{ Step = 'Liên kết Bánh đà vào OKR/OGSM và Kỷ luật phân bổ vốn'; Actions = @('Đảm bảo mọi dự án đầu tư, tuyển dụng và OKR hàng quý của công ty đều phải trả lời được: ''Việc này đẩy mắt xích nào của Bánh đà quay nhanh hơn?''.', 'Từ chối các cơ hội kinh doanh ngắn hạn (Shiny Objects) nằm ngoài vòng quay của bánh đà.') },
    @{ Step = 'Truyền thông Bánh đà toàn công ty và Đánh giá gia tốc hàng quý'; Actions = @('Trực quan hóa sơ đồ Bánh đà tại nơi làm việc và trong buổi họp định kỳ để mọi nhân viên từ tuyến đầu đến hậu phương đều thấy vai trò của mình.', 'Đo lường gia tốc quay của bánh đà mỗi quý (tỷ lệ tăng trưởng tự nhiên Organic/Referral trên tổng doanh thu tăng dần theo thời gian).') }
)
$Rules = @(
    'Bài kiểm tra Bánh đà thực thụ: Khi bánh đà quay đến vòng thứ 10, chi phí để có thêm 1 đồng doanh thu mới (Marginal CAC) phải có xu hướng GIẢM xuống, chứ không tăng lên.',
    'Giới hạn số mắt xích: Một Bánh đà hiệu quả nhất có từ 4 đến 6 mắt xích; ít hơn 4 quá sơ sài, nhiều hơn 6 quá phức tạp khó nhớ.',
    'Công thức Tăng trưởng bền vững = Động lực tạo ra từ Lực đẩy (Force) - Tổn thất do Lực cản (Friction) trong trải nghiệm khách hàng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết kế Bánh đà tăng trưởng bền vững (Growth Flywheel) dài hạn'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
