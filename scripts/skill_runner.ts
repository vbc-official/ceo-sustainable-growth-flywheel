import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
