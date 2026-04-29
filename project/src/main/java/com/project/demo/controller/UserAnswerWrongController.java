package com.project.demo.controller;

import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.AccessToken;
import com.project.demo.entity.StudentUsers;
import com.project.demo.entity.UserAnswerWrong;
import com.project.demo.service.AccessTokenService;
import com.project.demo.service.StudentUsersService;
import com.project.demo.service.UserAnswerWrongService;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 错题记录
 */
@RestController
@RequestMapping("user_answer_wrong")
public class UserAnswerWrongController extends BaseController<UserAnswerWrong, UserAnswerWrongService> {
    @Autowired
    private AccessTokenService accessTokenService;

    @Autowired
    private StudentUsersService studentUsersService;

    /**
     * 服务对象
     */
    @Autowired
    public UserAnswerWrongController(UserAnswerWrongService service) {
        setService(service);
    }

    /**
     * 导出错题记录 Excel，仅导出当前登录学生自己的数据
     */
    @RequestMapping("/export_db")
    public void exportDb(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Integer loginStudentId = getLoginStudentId(request);
        if (loginStudentId == null) {
            throw new RuntimeException("未获取到当前登录学生信息");
        }

        Map<String, String> queryMap = service.readQuery(request);
        queryMap.remove("student_id");
        queryMap.put("student_id", String.valueOf(loginStudentId));

        Map<String, String> configMap = service.readConfig(request);
        configMap.put("page", null);
        configMap.put("size", null);
        configMap.put("field", null);        Query query = service.select(queryMap, configMap);
        List<UserAnswerWrong> list = query.getResultList();        XSSFWorkbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("错题记录");
        String[] headers = {
                "错题记录ID", "科目名称", "题目类型", "题目", "选项", "试卷ID", "评分状态", "分数",
                "用户提交的答案", "参考答案", "评分详情", "提交人", "学生ID", "客观题得分",
                "主观题得分", "创建时间", "更新时间"
        };        Row headerRow = sheet.createRow(0);
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
        }        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        for (int i = 0; i < list.size(); i++) {
            UserAnswerWrong item = list.get(i);
            Row row = sheet.createRow(i + 1);
            row.createCell(0).setCellValue(item.getUser_answer_id() == null ? "" : String.valueOf(item.getUser_answer_id()));
            row.createCell(1).setCellValue(item.getSubject_name() == null ? "" : item.getSubject_name());
            row.createCell(2).setCellValue(item.getType() == null ? "" : item.getType());
            row.createCell(3).setCellValue(item.getTitle() == null ? "" : item.getTitle());
            row.createCell(4).setCellValue(item.getQuestion_item() == null ? "" : item.getQuestion_item());
            row.createCell(5).setCellValue(item.getExam_id() == null ? "" : String.valueOf(item.getExam_id()));
            row.createCell(6).setCellValue(item.getScore_state() == null ? "" : String.valueOf(item.getScore_state()));
            row.createCell(7).setCellValue(item.getScore() == null ? "" : String.valueOf(item.getScore()));
            row.createCell(8).setCellValue(item.getAnswers() == null ? "" : item.getAnswers());
            row.createCell(9).setCellValue(item.getAnswer() == null ? "" : item.getAnswer());
            row.createCell(10).setCellValue(item.getScore_detail() == null ? "" : item.getScore_detail());
            row.createCell(11).setCellValue(item.getNickname() == null ? "" : item.getNickname());
            row.createCell(12).setCellValue(item.getStudent_id() == null ? "" : String.valueOf(item.getStudent_id()));
            row.createCell(13).setCellValue(item.getObjective_score() == null ? "" : String.valueOf(item.getObjective_score()));
            row.createCell(14).setCellValue(item.getSubjective_score() == null ? "" : String.valueOf(item.getSubjective_score()));
            row.createCell(15).setCellValue(item.getCreateTime() == null ? "" : sdf.format(item.getCreateTime()));
            row.createCell(16).setCellValue(item.getUpdateTime() == null ? "" : sdf.format(item.getUpdateTime()));
        }

        for (int i = 0; i < headers.length; i++) {
            sheet.autoSizeColumn(i);
            sheet.setColumnWidth(i, Math.min(sheet.getColumnWidth(i) + 2048, 255 * 256));
        }

        String fileName = URLEncoder.encode("错题记录.xlsx", "UTF-8").replaceAll("\\+", "%20");
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment;filename=" + fileName);
        workbook.write(response.getOutputStream());
        workbook.close();
    }

    private Integer getLoginStudentId(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        if (token == null || token.trim().isEmpty()) {
            return null;
        }

        Map<String, String> tokenQuery = new HashMap<>();
        tokenQuery.put("token", token);
        AccessToken accessToken = accessTokenService.findOne(tokenQuery);
        if (accessToken == null || accessToken.getUser_id() == null) {
            return null;
        }

        Map<String, String> studentQuery = new HashMap<>();
        studentQuery.put("user_id", String.valueOf(accessToken.getUser_id()));
        StudentUsers studentUsers = studentUsersService.findOne(studentQuery);
        if (studentUsers == null) {
            return null;
        }
        return studentUsers.getStudent_users_id();
    }
}
