package com.bsr;
import java.util.*;
import org.apache.ibatis.annotations.*;
/** SQL text is constructed only by server-side whitelisted services. Values are bound. */
@Mapper
public interface SqlMapper {
 @Select("${sql}") List<Map<String,Object>> query(Map<String,Object> args);
 @Update("${sql}") int update(Map<String,Object> args);
 @Insert("${sql}") @Options(useGeneratedKeys=true,keyProperty="generatedId") int insert(Map<String,Object> args);
}
