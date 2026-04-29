package com.project.demo.controller;

import com.project.demo.entity.CourseInformation;
import com.project.demo.entity.TeacherUser;
import com.project.demo.service.CourseInformationService;
import com.project.demo.service.TeacherUserService;
import com.project.demo.service.AccessTokenService;
import com.alibaba.fastjson.JSON;
import com.project.demo.controller.base.BaseController;
import org.hibernate.SQLQuery;
import org.hibernate.transform.Transformers;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.util.StringUtils;

import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.*;


/**
 * 课程信息：(CourseInformation)表控制层
 *
 */
@RestController
@RequestMapping("/course_information")
public class CourseInformationController extends BaseController<CourseInformation, CourseInformationService> {

    @Autowired
    private TeacherUserService teacherUserService;

    @Autowired
    private AccessTokenService accessTokenService;

    /**
     * 课程信息对象
     */
    @Autowired
    public CourseInformationController(CourseInformationService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        CourseInformation course_information = new CourseInformation();
            course_information.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
            Map<String, String> mapcourse_number = new HashMap<>();
        mapcourse_number.put("course_number",String.valueOf(paramMap.get("course_number")));
        List listcourse_number = service.select(mapcourse_number, new HashMap<>()).getResultList();
        if (listcourse_number.size()>0){
            return error(30000, "字段课程编号内容不能重复");
        }
            course_information.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                course_information.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                // 从 x-auth-token 中获取当前登录用户的 user_id，查询 teacher_user 表得到 teacher_user_id
                String token = request.getHeader("x-auth-token");
                if (token != null && !token.isEmpty()) {
                    Map<String, String> tokenQuery = new HashMap<>();
                    tokenQuery.put("token", token);
                    com.project.demo.entity.AccessToken accessToken = accessTokenService.findOne(tokenQuery);
                    if (accessToken != null && accessToken.getUser_id() != null) {
                        Map<String, String> teacherQuery = new HashMap<>();
                        teacherQuery.put("user_id", String.valueOf(accessToken.getUser_id()));
                        TeacherUser teacherUser = teacherUserService.findOne(teacherQuery);
                        if (teacherUser != null) {
                            course_information.setTeacher_user(teacherUser.getTeacher_user_id());
                            course_information.setTeachers_name(teacherUser.getTeachers_name());
                        } else {
                            course_information.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                            course_information.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                        }
                    } else {
                        course_information.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                        course_information.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                    }
                } else {
                    course_information.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                    course_information.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                }
                course_information.setClass_name_time(paramMap.get("class_name_time")==null?null:String.valueOf(paramMap.get("class_name_time")));
                course_information.setDifficulty_level(paramMap.get("difficulty_level")==null?null:String.valueOf(paramMap.get("difficulty_level")));
                course_information.setCourse_cover(paramMap.get("course_cover")==null?null:String.valueOf(paramMap.get("course_cover")));
                course_information.setCourse_introduction(paramMap.get("course_introduction")==null?null:String.valueOf(paramMap.get("course_introduction")));
                course_information.setCourse_specificss(paramMap.get("course_specificss")==null?null:String.valueOf(paramMap.get("course_specificss")));
            course_information.setHits(paramMap.get("hits")==null?null:Integer.valueOf(String.valueOf(paramMap.get("hits"))));
        course_information.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        course_information.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        course_information.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
        course_information.setExamine_state(paramMap.get("examine_state")==null?null:String.valueOf(paramMap.get("examine_state")));
            course_information.setCourse_selection_information_limit_times(paramMap.get("course_selection_information_limit_times")==null?null:String.valueOf(paramMap.get("course_selection_information_limit_times")));
                                                                                    course_information.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(course_information);
        System.out.println("课程信息新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        CourseInformation course_information = new CourseInformation();
            course_information.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                    course_information.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                    course_information.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                    course_information.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                    course_information.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                    course_information.setClass_name_time(paramMap.get("class_name_time")==null?null:String.valueOf(paramMap.get("class_name_time")));
                    course_information.setDifficulty_level(paramMap.get("difficulty_level")==null?null:String.valueOf(paramMap.get("difficulty_level")));
                    course_information.setCourse_cover(paramMap.get("course_cover")==null?null:String.valueOf(paramMap.get("course_cover")));
                    course_information.setCourse_introduction(paramMap.get("course_introduction")==null?null:String.valueOf(paramMap.get("course_introduction")));
                    course_information.setCourse_specificss(paramMap.get("course_specificss")==null?null:String.valueOf(paramMap.get("course_specificss")));
                course_information.setHits(paramMap.get("hits")==null?null:Integer.valueOf(String.valueOf(paramMap.get("hits"))));
        course_information.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        course_information.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        course_information.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
        course_information.setExamine_state(paramMap.get("examine_state")==null?null:String.valueOf(paramMap.get("examine_state")));
            course_information.setCourse_selection_information_limit_times(paramMap.get("course_selection_information_limit_times")==null?null:String.valueOf(paramMap.get("course_selection_information_limit_times")));
                                        this.setEntity(queryMap,configMap,course_information);
        System.out.println("课程信息修改成功");
        return success(1);
    }
    @RequestMapping("/get_hits_list")
    public Map<String, Object> getHits(HttpServletRequest request) {
        Map<String,String> paramMap = service.readQuery(request);
        if (paramMap.get("user_id")==null||paramMap.get("user_id").equals("")){
						return this.getList(request);
			        }else{
            try {
                if (paramMap.get("examine_state")!=null && !paramMap.get("examine_state").equals("")){
                    paramMap.put("examine_state", URLDecoder.decode(paramMap.get("examine_state"), "UTF-8"));
                }
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
            }
						//查询该用户收藏
			String hitsSource = "SELECT COUNT( collect_id ) AS hits_count, source_id FROM collect WHERE source_table = 'course_information' AND user_id = "+paramMap.get("user_id")+" GROUP BY source_id ORDER BY MAX(create_time) desc";
									Query hitsSourceSelect = service.runCountSql(hitsSource);
			            hitsSourceSelect.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
            List<Map<String,Object>> hitsSourceList = hitsSourceSelect.getResultList();
            //判断是否为空,代表当前用户暂无点击数据，那么取其他用户的最常点击
            if (hitsSourceList==null || hitsSourceList.size()<=0){
								hitsSource = "SELECT COUNT( collect_id ) AS hits_count, source_id FROM collect WHERE source_table = 'course_information' GROUP BY source_id ORDER BY MAX(create_time) desc";
												hitsSourceSelect = service.runCountSql(hitsSource);
				                hitsSourceSelect.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                hitsSourceList = hitsSourceSelect.getResultList();
            }
						String table_name = "course_information";
			String table_id = "course_information_id";
			String type_name = "course_category";
			            //二次处理-如果依旧为空则取添加时间前12条数据
            if (hitsSourceList==null || hitsSourceList.size()<=0){
                String sql = "SELECT * FROM " + table_name;
                if (paramMap.get("examine_state")!=null && !paramMap.get("examine_state").equals("")){
                    sql = sql + " where examine_state = '"+paramMap.get("examine_state")+"'";
                }
                sql = sql + " ORDER BY create_time DESC LIMIT 0,12";
				                Query select = service.runCountSql(sql);
				                select.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                List list = select.getResultList();
                Map<String, Object> map=new HashMap<>();
                map.put("list",list);
                map.put("count",list.size());
                return success(map);
            }else {
                //对用户点击量进行排序取得最大值
                double max = 0;
                int maxSourceId = 0;
                for (Map<String,Object> map:hitsSourceList) {
                    double hitsCount = Double.parseDouble(String.valueOf(map.get("hits_count")));
                    if (hitsCount > max){
                        max = hitsCount;
												maxSourceId = Integer.parseInt(String.valueOf(map.get("source_id")));
						                    }
                }
                //查询该用户点击最大值的种类
				String typeSql = "SELECT " + type_name + " FROM "  + table_name + " WHERE " + table_id + " = " + maxSourceId;
								Query typeSelect = service.runCountSql(typeSql);
				                typeSelect.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                List<Map<String,Object>> typeList = typeSelect.getResultList();
                //如果为空则取添加时间前12条数据
                if (typeList==null || typeList.size()<=0){
					String sql = "SELECT * FROM " + table_name;
                    if (paramMap.get("examine_state")!=null && !paramMap.get("examine_state").equals("")){
                        sql = sql + " where examine_state = '"+paramMap.get("examine_state")+"'";
                    }
                    sql = sql + " ORDER BY create_time DESC LIMIT 0,12";
										Query select = service.runCountSql(sql);
					                    select.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                    List list = select.getResultList();
                    Map<String, Object> map=new HashMap<>();
                    map.put("list",list);
                    map.put("count",list.size());
                    return success(map);
                }else {
                    String typeName = String.valueOf(typeList.get(0).get(type_name));
                    //查询该种类的数据
                    String sql = "SELECT * FROM "  + table_name + " WHERE " + type_name + " = '"+typeName+"'" ;
                    if (paramMap.get("examine_state")!=null && !paramMap.get("examine_state").equals("")){
                        sql = sql + " and examine_state = '"+paramMap.get("examine_state")+"' ORDER BY create_time DESC limit 0,12";
                    }else {
                        sql = sql + " ORDER BY create_time DESC limit 0,12";
                    }
										Query resultSelect = service.runCountSql(sql);
					                    resultSelect.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                    List resultList = resultSelect.getResultList();
                    //如果为空则取添加时间前12条数据
                    if (resultList==null || resultList.size()<=0){
						sql = "SELECT * FROM " + table_name;
                        if (paramMap.get("examine_state")!=null && !paramMap.get("examine_state").equals("")){
                            sql = sql + " where examine_state = '"+paramMap.get("examine_state")+"'";
                        }
                        sql = sql + " ORDER BY create_time DESC LIMIT 0,12";
												Query select = service.runCountSql(sql);
						                        select.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                        List list = select.getResultList();
                        Map<String, Object> map=new HashMap<>();
                        map.put("list",list);
                        map.put("count",list.size());
                        return success(map);
                    }else {
                        //对结果排序-冒泡排序
                        for (int i = resultList.size() - 1; i > 0; i--) {
                            // 是否发生交换
                            boolean swapped = false;
                            for (int j = 0; j < i; j++) {
								Map<String, Object> leftMap = (Map<String, Object>) resultList.get(j);
								Map<String, Object> rightMap = (Map<String, Object>) resultList.get(j + 1);
								if((int) leftMap.get("hits") < (int) rightMap.get("hits")){
								    Map<String, Object> temp = rightMap;
								    rightMap = leftMap;
								    leftMap = temp;
								    swapped = true;
								}
                            }
                            if (!swapped) {
                                // 没有发生交换，则说明数组已有序,停止冒泡
                                break;
                            }
                        }
                        //判断是否有12条-如果不足则计算其他类型和用户当前点击最多的余弦相似度，依次往下取得数据
                        if (resultList.size()<12) {
							String typeCosSql = "SELECT " + type_name + " FROM "  + table_name + " WHERE " + type_name + " <> '" + typeName + "' GROUP BY " + type_name;
														Query typeCosSelect = service.runCountSql(typeCosSql);
							                            typeCosSelect.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                            List<Map<String, Object>> typeCosList = typeCosSelect.getResultList();
                            if (typeCosList != null && typeCosList.size() > 0) {
                                for (Map<String, Object> typeCos : typeCosList) {
                                    typeCos.put("cosSim", calculateCosineSimilarity(typeName, String.valueOf(typeCos.get(type_name))));
                                }
                                //冒泡根据相似度排序
                                for (int i = typeCosList.size() - 1; i > 0; i--) {
                                    // 是否发生交换
                                    boolean swapped = false;
                                    for (int j = 0; j < i; j++) {
                                        Map<String, Object> leftMap = typeCosList.get(j);
                                        Map<String, Object> rightMap = typeCosList.get(j + 1);
                                        if (Double.parseDouble(String.valueOf(leftMap.get("cosSim" ))) < Double.parseDouble(String.valueOf(rightMap.get("cosSim" )))) {
                                            Map<String, Object> temp = rightMap;
                                            rightMap = leftMap;
                                            leftMap = temp;
                                            swapped = true;
                                        }
                                    }
                                    if (!swapped) {
                                        // 没有发生交换，则说明数组已有序,停止冒泡
                                        break;
                                    }
                                }
                                //逐条加入数据
                                for (Map<String, Object> typeCos : typeCosList) {
									sql = "SELECT * FROM "  + table_name + " WHERE " + type_name + " = '" + String.valueOf(typeCos.get(type_name)) + "'";
                                    if (paramMap.get("examine_state")!=null && !paramMap.get("examine_state").equals("")){
                                        sql = sql + " and examine_state = '"+paramMap.get("examine_state")+"'";
                                    }
                                    sql = sql + " ORDER BY create_time DESC LIMIT 0," + (12 - resultList.size());
																		Query select = service.runCountSql(sql);
									                                    select.unwrap(SQLQuery.class).setResultTransformer(Transformers.ALIAS_TO_ENTITY_MAP);
                                    List list = select.getResultList();
                                    if (list != null && list.size() > 0) {
                                        resultList.addAll(list);
                                    }
                                    if (resultList.size() >= 12) {
                                        break;
                                    }
                                }
                            }
                        }
                        Map<String, Object> map=new HashMap<>();
                        map.put("list",resultList);
                        map.put("count",resultList.size());
                        return success(map);
                    }
                }

            }
        }
    }

    /**
     * 计算余弦相似度
     */
    private double calculateCosineSimilarity(String text1, String text2) {
        // 将文本分词并转换为向量表示
        Map<Character, Integer> wordCount1 = getWordCount(text1);
        Map<Character, Integer> wordCount2 = getWordCount(text2);

        double dotProduct = 0.0;
        double magnitude1 = 0.0;
        double magnitude2 = 0.0;

        for (Character word : wordCount1.keySet()) {
            int count1 = wordCount1.get(word);
            int count2 = wordCount2.getOrDefault(word, 0);
            dotProduct += count1 * count2;
            magnitude1 += Math.pow(count1, 2);
        }

        for (Integer count : wordCount2.values()) {
            magnitude2 += Math.pow(count, 2);
        }

        magnitude1 = Math.sqrt(magnitude1);
        magnitude2 = Math.sqrt(magnitude2);

        if (magnitude1 == 0.0 || magnitude2 == 0.0) {
            return 0.0;
        }

        return dotProduct / (magnitude1 * magnitude2);
    }

    private static Map<Character, Integer> getWordCount(String text) {
        Map<Character, Integer> wordCount = new HashMap<>();
        for (char c : text.toCharArray()) {
            wordCount.put(c, wordCount.getOrDefault(c, 0) + 1);
        }
        return wordCount;
    }



    /**
     * 修改审核状态
     *
     * @param id          要修改的记录ID
     * @param newState    新的审核状态
     * @return 提示信息：审核成功/失败
     */
    @Transactional
    @GetMapping("/update_examine_state")
    public String updateExamineState(Long id, String newState) throws IOException {
        // 检查传入的状态是否合法
        if (!newState.equals("未审核") && !newState.equals("已通过") && !newState.equals("未通过")) {
            return "非法的审核状态";
        }

        Map<String,String> queryMap = new HashMap<>();
        queryMap.put("id",String.valueOf(id));
        // 根据ID查找记录
        CourseInformation course_information = service.findOne(queryMap);

        if (course_information!=null) {
            // 更新审核状态
            course_information.setExamine_state(newState);
            this.setEntity(queryMap,new HashMap<>(),course_information);

            return "审核成功";
        } else {
            return "审核失败：记录不存在";
        }
    }

    /**
     * 增加课程点击数
     *
     * @param courseId 课程ID
     * @param userId 用户ID（可选）
     * @return 操作结果
     */
    @PostMapping("/{courseId}/hits")
    @Transactional
    public Map<String, Object> incrementHits(@PathVariable Integer courseId, 
                                             @RequestParam(required = false) Integer userId) {
        return service.incrementHits(courseId, userId);
    }

}
