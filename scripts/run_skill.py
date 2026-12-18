#!/usr/bin/env python3
"""Python runner and input validator for ceo-sustainable-growth-flywheel."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "500",
  "slug": "ceo-sustainable-growth-flywheel",
  "title": "Thiết kế Bánh đà tăng trưởng bền vững (Growth Flywheel) dài hạn",
  "description": "Tổng hợp chiến lược vận hành thành Bánh đà tăng trưởng khép kín (Growth Flywheel - Jim Collins / Amazon): xác định 4-6 mắt xích tự khuếch đại lẫn nhau, loại bỏ lực cản (Friction) và đo lường gia tốc quay của bánh đà qua từng quý.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Dữ liệu tăng trưởng 24 tháng qua",
      "detail": "Các nguồn mang lại khách hàng hiệu quả nhất (Organic, Referral, Ads, Đối tác) và chi phí tương ứng."
    },
    {
      "field": "Yếu tố khiến khách hàng yêu thích nhất",
      "detail": "Lý do thực sự khiến khách hàng cũ mua lại nhiều lần và giới thiệu bạn bè."
    },
    {
      "field": "Điểm nghẽn (Bottleneck) lớn nhất",
      "detail": "Khâu nào đang làm chậm tốc độ phục vụ khách hàng hoặc làm rơi rụng khách hàng nhiều nhất."
    },
    {
      "field": "Lợi thế quy mô tiềm năng",
      "detail": "Khi công ty lớn lên gấp 3 lần, yếu tố nào sẽ tự động rẻ hơn, nhanh hơn hoặc tốt hơn."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Giải mã chuỗi nhân quả từ các thành công lớn nhất trong quá khứ",
      "actions": [
        "Liệt kê 5-7 bước ngoặt tăng trưởng tốt nhất công ty từng đạt được và truy ngược lại xem điều gì đã kích hoạt chúng.",
        "Tìm ra chuỗi nhân quả tất yếu (Nếu làm tốt A -> Tự động dẫn tới B -> Thúc đẩy C -> Quay lại làm mạnh hơn A)."
      ]
    },
    {
      "stepTitle": "Vẽ Bánh đà tăng trưởng 4-6 mắt xích khép kín",
      "actions": [
        "Thiết kế vòng tròn gồm 4-6 mắt xích liên hoàn, rõ ràng và mang tính đặc thù của doanh nghiệp (ví dụ: Trải nghiệm khách hàng xuất sắc -> Khách hàng giới thiệu & Mua lại cao -> Tăng quy mô & Doanh thu -> Tái đầu tư giảm chi phí/nâng chất lượng sản phẩm -> Trải nghiệm càng xuất sắc hơn).",
        "Kiểm tra tính khép kín: mắt xích cuối cùng phải trực tiếp tạo ra động lực cho mắt xích đầu tiên mà không cần bơm tiền bên ngoài vô hạn."
      ]
    },
    {
      "stepTitle": "Xác định Chỉ số đo tốc độ từng mắt xích và Lực cản (Friction)",
      "actions": [
        "Gắn 01 chỉ số đo lường cốt lõi cho mỗi mắt xích trên bánh đà (ví dụ: NPS, Tỷ lệ giới thiệu, Biên lợi nhuận tái đầu tư, Tốc độ giao hàng).",
        "Tìm ra 2-3 'lực ma sát' lớn nhất đang hãm tốc độ quay của bánh đà (ví dụ: quy trình onboarding rườm rà, tỷ lệ lỗi sản phẩm cao, thanh toán phức tạp) để tập trung gỡ bỏ."
      ]
    },
    {
      "stepTitle": "Liên kết Bánh đà vào OKR/OGSM và Kỷ luật phân bổ vốn",
      "actions": [
        "Đảm bảo mọi dự án đầu tư, tuyển dụng và OKR hàng quý của công ty đều phải trả lời được: 'Việc này đẩy mắt xích nào của Bánh đà quay nhanh hơn?'.",
        "Từ chối các cơ hội kinh doanh ngắn hạn (Shiny Objects) nằm ngoài vòng quay của bánh đà."
      ]
    },
    {
      "stepTitle": "Truyền thông Bánh đà toàn công ty và Đánh giá gia tốc hàng quý",
      "actions": [
        "Trực quan hóa sơ đồ Bánh đà tại nơi làm việc và trong buổi họp định kỳ để mọi nhân viên từ tuyến đầu đến hậu phương đều thấy vai trò của mình.",
        "Đo lường gia tốc quay của bánh đà mỗi quý (tỷ lệ tăng trưởng tự nhiên Organic/Referral trên tổng doanh thu tăng dần theo thời gian)."
      ]
    }
  ],
  "rules": [
    "Bài kiểm tra Bánh đà thực thụ: Khi bánh đà quay đến vòng thứ 10, chi phí để có thêm 1 đồng doanh thu mới (Marginal CAC) phải có xu hướng GIẢM xuống, chứ không tăng lên.",
    "Giới hạn số mắt xích: Một Bánh đà hiệu quả nhất có từ 4 đến 6 mắt xích; ít hơn 4 quá sơ sài, nhiều hơn 6 quá phức tạp khó nhớ.",
    "Công thức Tăng trưởng bền vững = Động lực tạo ra từ Lực đẩy (Force) - Tổn thất do Lực cản (Friction) trong trải nghiệm khách hàng."
  ],
  "pitfalls": [
    "Vẽ bánh đà chung chung kiểu sách giáo khoa mà không phản ánh cơ chế kinh tế thực sự của ngành mình.",
    "Chỉ tập trung chạy theo các chiến dịch ngắn hạn (đốt tiền khuyến mãi/ads) mà bỏ qua việc gỡ bỏ lực cản ở khâu sản phẩm và chăm sóc sau bán.",
    "Thay đổi định hướng bánh đà liên tục mỗi 6 tháng, không đủ kiên nhẫn tích lũy động lượng (Compound Effect)."
  ],
  "checklist": [
    "Sơ đồ Bánh đà tăng trưởng (Growth Flywheel) 4-6 mắt xích đặc thù của doanh nghiệp.",
    "Bảng chỉ số đo lường từng mắt xích (Flywheel Metrics) và Danh sách Lực cản cần xóa bỏ.",
    "Bản đồ liên kết giữa Bánh đà tăng trưởng với OGSM/OKR quý tới.",
    "Báo cáo theo dõi tỷ trọng tăng trưởng tự nhiên (Organic & Referral Ratio) qua các quý."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
