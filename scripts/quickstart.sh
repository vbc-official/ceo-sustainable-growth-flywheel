#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="500"
SKILL_SLUG="ceo-sustainable-growth-flywheel"
REPO_URL="https://github.com/vbc-official/ceo-sustainable-growth-flywheel.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Dữ liệu tăng trưởng 24 tháng qua" "Các nguồn mang lại khách hàng hiệu quả nhất (Organic, Referral, Ads, Đối tác) và chi phí tương ứng."
  printf '  - %s: %s\n' "Yếu tố khiến khách hàng yêu thích nhất" "Lý do thực sự khiến khách hàng cũ mua lại nhiều lần và giới thiệu bạn bè."
  printf '  - %s: %s\n' "Điểm nghẽn (Bottleneck) lớn nhất" "Khâu nào đang làm chậm tốc độ phục vụ khách hàng hoặc làm rơi rụng khách hàng nhiều nhất."
  printf '  - %s: %s\n' "Lợi thế quy mô tiềm năng" "Khi công ty lớn lên gấp 3 lần, yếu tố nào sẽ tự động rẻ hơn, nhanh hơn hoặc tốt hơn."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Sơ đồ Bánh đà tăng trưởng (Growth Flywheel) 4-6 mắt xích đặc thù của doanh nghiệp."
  printf '%s\n' "2. [ ] Bảng chỉ số đo lường từng mắt xích (Flywheel Metrics) và Danh sách Lực cản cần xóa bỏ."
  printf '%s\n' "3. [ ] Bản đồ liên kết giữa Bánh đà tăng trưởng với OGSM/OKR quý tới."
  printf '%s\n' "4. [ ] Báo cáo theo dõi tỷ trọng tăng trưởng tự nhiên (Organic & Referral Ratio) qua các quý."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
