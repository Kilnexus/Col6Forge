; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM203.f"
@fmt_fm203_90001 = private unnamed_addr constant [32 x i8] c"                         FM203\0A\00", align 1
@fmt_fm203_90000 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM203\0A\00", align 1
@fmt_fm203_80000 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@fmt_fm203_80002 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm203_80010 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm203_80012 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm203_80018 = private unnamed_addr constant [32 x i8] c"     %5d       FAIL  %14s %14s\0A\00", align 1
@fmt_fm203_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm203_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm203_90006 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm203_90008 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm203_90010 = private unnamed_addr constant [49 x i8] c"         FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm203_90012 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm203_90014 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm203_90016 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm203_90020 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@fmt_fm203_90022 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@fmt_fm203_90024 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define void @fm203_() {
entry:
  %t0 = alloca i8, i32 5
  %t1 = alloca i8
  %t2 = alloca i8, i32 5
  %t3 = alloca i8
  %t4 = alloca i8, i32 10
  %t5 = alloca i8, i32 2
  %t6 = alloca i8, i32 10
  %t7 = alloca i8, i32 2
  %t8 = alloca i32
  %t9 = alloca i32
  %t10 = alloca i32
  %t11 = alloca i32
  %t12 = alloca i32
  %t13 = alloca i32
  %t14 = alloca i32
  %t15 = alloca i32
  %t16 = alloca i32
  %t17 = alloca i32
  br label %bb0
bb0:
  store i32 5, ptr %t8
  store i32 6, ptr %t9
  store i32 0, ptr %t10
  store i32 0, ptr %t11
  store i32 0, ptr %t12
  store i32 0, ptr %t13
  %t18 = load i32, ptr %t9
  %t19 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t18, ptr %t19, ptr null, ptr null, i32 0, i32 0)
  br label %bb7
bb7:
  %t20 = load i32, ptr %t9
  %t21 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t20, ptr %t21, ptr null, ptr null, i32 0, i32 0)
  br label %bb8
bb8:
  %t22 = load i32, ptr %t9
  %t23 = getelementptr [35 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t22, ptr %t23, ptr null, ptr null, i32 0, i32 0)
  br label %bb9
bb9:
  %t24 = load i32, ptr %t9
  %t25 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t24, ptr %t25, ptr null, ptr null, i32 0, i32 0)
  br label %bb10
bb10:
  %t26 = load i32, ptr %t9
  %t27 = getelementptr [49 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t26, ptr %t27, ptr null, ptr null, i32 0, i32 0)
  br label %bb11
bb11:
  %t28 = load i32, ptr %t9
  %t29 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t28, ptr %t29, ptr null, ptr null, i32 0, i32 0)
  br label %bb12
bb12:
  %t30 = load i32, ptr %t9
  %t31 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t30, ptr %t31, ptr null, ptr null, i32 0, i32 0)
  br label %bb13
bb13:
  %t32 = load i32, ptr %t9
  %t33 = getelementptr [32 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t32, ptr %t33, ptr null, ptr null, i32 0, i32 0)
  br label %bb14
bb14:
  %t34 = load i32, ptr %t9
  %t35 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t34, ptr %t35, ptr null, ptr null, i32 0, i32 0)
  br label %bb15
bb15:
  %t36 = load i32, ptr %t9
  %t37 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t36, ptr %t37, ptr null, ptr null, i32 0, i32 0)
  br label %bb16
bb16:
  %t38 = load i32, ptr %t9
  %t39 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t38, ptr %t39, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t40 = load i32, ptr %t9
  %t41 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t40, ptr %t41, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  br label %do_prelude0
do_prelude0:
  store i32 1, ptr %t14
  %t42 = icmp sle i32 1, 5
  %t43 = icmp ne i32 1, 0
  br i1 %t43, label %do_trip_range3, label %do_trip_zero_step4
do_trip_zero_step4:
  %t44 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t44, i32 150, i32 7)
  %t45 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t45)
  call void @llvm.trap()
  unreachable
do_trip_range3:
  br i1 %t42, label %do_trip_calc1, label %do_trip_empty2
do_trip_calc1:
  %t46 = sub i32 5, 1
  %t47 = add i32 %t46, 1
  %t48 = sdiv i32 %t47, 1
  %t49 = sext i32 %t48 to i64
  br label %do_trip_done5
do_trip_empty2:
  br label %do_trip_done5
do_trip_done5:
  %t50 = phi i64 [ %t49, %do_trip_calc1 ], [ 0, %do_trip_empty2 ]
  br label %do_test6
do_test6:
  %t51 = phi i64 [ 0, %do_trip_done5 ], [ %t52, %do_inc7 ]
  %t53 = icmp slt i64 %t51, %t50
  br i1 %t53, label %bb19, label %bb22
bb19:
  %t54 = load i32, ptr %t14
  %t55 = sext i32 %t54 to i64
  %t56 = sub i64 %t55, 1
  %t57 = mul i64 %t56, 1
  %t58 = add i64 0, %t57
  %t59 = getelementptr i8, ptr %t0, i64 %t58
  %t60 = alloca i8
  %t61 = getelementptr i8, ptr %t60, i32 0
  store i8 32, ptr %t61
  %t62 = alloca i32
  store i32 0, ptr %t62
  br label %str_loop_cond8
str_loop_cond8:
  %t63 = load i32, ptr %t62
  %t64 = icmp slt i32 %t63, 1
  br i1 %t64, label %str_loop_body9, label %str_loop_end13
str_loop_body9:
  %t65 = icmp slt i32 %t63, 1
  br i1 %t65, label %str_copy10, label %str_pad11
str_copy10:
  %t66 = getelementptr i8, ptr %t60, i32 %t63
  %t67 = load i8, ptr %t66
  %t68 = getelementptr i8, ptr %t59, i32 %t63
  store i8 %t67, ptr %t68
  br label %str_loop_inc12
str_pad11:
  %t69 = getelementptr i8, ptr %t59, i32 %t63
  store i8 32, ptr %t69
  br label %str_loop_inc12
str_loop_inc12:
  %t70 = add i32 %t63, 1
  store i32 %t70, ptr %t62
  br label %str_loop_cond8
str_loop_end13:
  %t71 = load i32, ptr %t14
  %t72 = sext i32 %t71 to i64
  %t73 = sub i64 %t72, 1
  %t74 = mul i64 %t73, 1
  %t75 = add i64 0, %t74
  %t76 = getelementptr i8, ptr %t2, i64 %t75
  %t77 = alloca i8
  %t78 = getelementptr i8, ptr %t77, i32 0
  store i8 32, ptr %t78
  %t79 = alloca i32
  store i32 0, ptr %t79
  br label %str_loop_cond14
str_loop_cond14:
  %t80 = load i32, ptr %t79
  %t81 = icmp slt i32 %t80, 1
  br i1 %t81, label %str_loop_body15, label %str_loop_end19
str_loop_body15:
  %t82 = icmp slt i32 %t80, 1
  br i1 %t82, label %str_copy16, label %str_pad17
str_copy16:
  %t83 = getelementptr i8, ptr %t77, i32 %t80
  %t84 = load i8, ptr %t83
  %t85 = getelementptr i8, ptr %t76, i32 %t80
  store i8 %t84, ptr %t85
  br label %str_loop_inc18
str_pad17:
  %t86 = getelementptr i8, ptr %t76, i32 %t80
  store i8 32, ptr %t86
  br label %str_loop_inc18
str_loop_inc18:
  %t87 = add i32 %t80, 1
  store i32 %t87, ptr %t79
  br label %str_loop_cond14
str_loop_end19:
  br label %L312
L312:
  br label %do_inc7
do_inc7:
  %t88 = load i32, ptr %t14
  %t89 = add i32 %t88, 1
  store i32 %t89, ptr %t14
  %t52 = add i64 %t51, 1
  br label %do_test6
bb22:
  store i32 31, ptr %t15
  %t90 = load i32, ptr %t13
  %t91 = icmp slt i32 %t90, 0
  br i1 %t91, label %L30310, label %arith_if_zero20
arith_if_zero20:
  %t92 = icmp eq i32 %t90, 0
  br i1 %t92, label %L310, label %L30310
L310:
  br label %bb25
bb25:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t93 = sext i32 2 to i64
  %t94 = sub i64 %t93, 1
  %t95 = mul i64 %t94, 1
  %t96 = add i64 0, %t95
  %t97 = getelementptr i8, ptr %t0, i64 %t96
  %t98 = alloca i8
  %t99 = getelementptr i8, ptr %t98, i32 0
  store i8 86, ptr %t99
  %t100 = alloca i32
  store i32 0, ptr %t100
  br label %str_loop_cond21
str_loop_cond21:
  %t101 = load i32, ptr %t100
  %t102 = icmp slt i32 %t101, 1
  br i1 %t102, label %str_loop_body22, label %str_loop_end26
str_loop_body22:
  %t103 = icmp slt i32 %t101, 1
  br i1 %t103, label %str_copy23, label %str_pad24
str_copy23:
  %t104 = getelementptr i8, ptr %t98, i32 %t101
  %t105 = load i8, ptr %t104
  %t106 = getelementptr i8, ptr %t97, i32 %t101
  store i8 %t105, ptr %t106
  br label %str_loop_inc25
str_pad24:
  %t107 = getelementptr i8, ptr %t97, i32 %t101
  store i8 32, ptr %t107
  br label %str_loop_inc25
str_loop_inc25:
  %t108 = add i32 %t101, 1
  store i32 %t108, ptr %t100
  br label %str_loop_cond21
str_loop_end26:
  %t109 = sext i32 2 to i64
  %t110 = sub i64 %t109, 1
  %t111 = mul i64 %t110, 1
  %t112 = add i64 0, %t111
  %t113 = getelementptr i8, ptr %t0, i64 %t112
  %t114 = alloca i8
  %t115 = getelementptr i8, ptr %t114, i32 0
  store i8 86, ptr %t115
  %t116 = call i32 @col6forge_char_compare(ptr %t113, i32 1, ptr %t114, i32 1)
  %t117 = icmp eq i32 %t116, 0
  br i1 %t117, label %if_then27, label %L40310
if_then27:
  store i32 1, ptr %t16
  br label %L40310
L40310:
  %t118 = load i32, ptr %t16
  %t119 = sub i32 %t118, 1
  %t120 = icmp slt i32 %t119, 0
  br i1 %t120, label %L20310, label %arith_if_zero28
arith_if_zero28:
  %t121 = icmp eq i32 %t119, 0
  br i1 %t121, label %L10310, label %L20310
L30310:
  %t122 = load i32, ptr %t12
  %t123 = add i32 %t122, 1
  store i32 %t123, ptr %t12
  br label %bb31
bb31:
  %t124 = load i32, ptr %t9
  %t125 = load i32, ptr %t15
  %t126 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t127 = alloca i32, i32 1
  %t128 = getelementptr i32, ptr %t127, i32 0
  store i32 %t125, ptr %t128
  %t129 = alloca ptr, i32 1
  %t130 = getelementptr ptr, ptr %t129, i32 0
  store ptr %t128, ptr %t130
  %t131 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t124, ptr %t126, ptr %t129, ptr %t131, i32 1, i32 0)
  br label %bb32
bb32:
  %t132 = load i32, ptr %t13
  %t133 = icmp slt i32 %t132, 0
  br i1 %t133, label %L10310, label %arith_if_zero29
arith_if_zero29:
  %t134 = icmp eq i32 %t132, 0
  br i1 %t134, label %L321, label %L20310
L10310:
  %t135 = load i32, ptr %t10
  %t136 = add i32 %t135, 1
  store i32 %t136, ptr %t10
  br label %bb34
bb34:
  %t137 = load i32, ptr %t9
  %t138 = load i32, ptr %t15
  %t139 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t140 = alloca i32, i32 1
  %t141 = getelementptr i32, ptr %t140, i32 0
  store i32 %t138, ptr %t141
  %t142 = alloca ptr, i32 1
  %t143 = getelementptr ptr, ptr %t142, i32 0
  store ptr %t141, ptr %t143
  %t144 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t137, ptr %t139, ptr %t142, ptr %t144, i32 1, i32 0)
  br label %bb35
bb35:
  br label %L321
L20310:
  %t145 = load i32, ptr %t11
  %t146 = add i32 %t145, 1
  store i32 %t146, ptr %t11
  br label %bb37
bb37:
  %t147 = load i32, ptr %t9
  %t148 = load i32, ptr %t15
  %t149 = load i32, ptr %t16
  %t150 = load i32, ptr %t17
  %t151 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t152 = alloca i32, i32 3
  %t153 = getelementptr i32, ptr %t152, i32 0
  store i32 %t148, ptr %t153
  %t154 = getelementptr i32, ptr %t152, i32 1
  store i32 %t149, ptr %t154
  %t155 = getelementptr i32, ptr %t152, i32 2
  store i32 %t150, ptr %t155
  %t156 = alloca ptr, i32 3
  %t157 = getelementptr ptr, ptr %t156, i32 0
  store ptr %t153, ptr %t157
  %t158 = getelementptr ptr, ptr %t156, i32 1
  store ptr %t154, ptr %t158
  %t159 = getelementptr ptr, ptr %t156, i32 2
  store ptr %t155, ptr %t159
  %t160 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t147, ptr %t151, ptr %t156, ptr %t160, i32 3, i32 0)
  br label %L321
L321:
  br label %bb39
bb39:
  store i32 32, ptr %t15
  %t161 = load i32, ptr %t13
  %t162 = icmp slt i32 %t161, 0
  br i1 %t162, label %L30320, label %arith_if_zero30
arith_if_zero30:
  %t163 = icmp eq i32 %t161, 0
  br i1 %t163, label %L320, label %L30320
L320:
  br label %bb42
bb42:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t164 = sext i32 3 to i64
  %t165 = sub i64 %t164, 1
  %t166 = mul i64 %t165, 1
  %t167 = add i64 0, %t166
  %t168 = getelementptr i8, ptr %t0, i64 %t167
  %t169 = alloca i8
  %t170 = getelementptr i8, ptr %t169, i32 0
  store i8 43, ptr %t170
  %t171 = alloca i32
  store i32 0, ptr %t171
  br label %str_loop_cond31
str_loop_cond31:
  %t172 = load i32, ptr %t171
  %t173 = icmp slt i32 %t172, 1
  br i1 %t173, label %str_loop_body32, label %str_loop_end36
str_loop_body32:
  %t174 = icmp slt i32 %t172, 1
  br i1 %t174, label %str_copy33, label %str_pad34
str_copy33:
  %t175 = getelementptr i8, ptr %t169, i32 %t172
  %t176 = load i8, ptr %t175
  %t177 = getelementptr i8, ptr %t168, i32 %t172
  store i8 %t176, ptr %t177
  br label %str_loop_inc35
str_pad34:
  %t178 = getelementptr i8, ptr %t168, i32 %t172
  store i8 32, ptr %t178
  br label %str_loop_inc35
str_loop_inc35:
  %t179 = add i32 %t172, 1
  store i32 %t179, ptr %t171
  br label %str_loop_cond31
str_loop_end36:
  %t180 = sext i32 3 to i64
  %t181 = sub i64 %t180, 1
  %t182 = mul i64 %t181, 1
  %t183 = add i64 0, %t182
  %t184 = getelementptr i8, ptr %t0, i64 %t183
  %t185 = alloca i8
  %t186 = getelementptr i8, ptr %t185, i32 0
  store i8 43, ptr %t186
  %t187 = call i32 @col6forge_char_compare(ptr %t184, i32 1, ptr %t185, i32 1)
  %t188 = icmp eq i32 %t187, 0
  br i1 %t188, label %if_then37, label %L40320
if_then37:
  store i32 1, ptr %t16
  br label %L40320
L40320:
  %t189 = load i32, ptr %t16
  %t190 = sub i32 %t189, 1
  %t191 = icmp slt i32 %t190, 0
  br i1 %t191, label %L20320, label %arith_if_zero38
arith_if_zero38:
  %t192 = icmp eq i32 %t190, 0
  br i1 %t192, label %L10320, label %L20320
L30320:
  %t193 = load i32, ptr %t12
  %t194 = add i32 %t193, 1
  store i32 %t194, ptr %t12
  br label %bb48
bb48:
  %t195 = load i32, ptr %t9
  %t196 = load i32, ptr %t15
  %t197 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t198 = alloca i32, i32 1
  %t199 = getelementptr i32, ptr %t198, i32 0
  store i32 %t196, ptr %t199
  %t200 = alloca ptr, i32 1
  %t201 = getelementptr ptr, ptr %t200, i32 0
  store ptr %t199, ptr %t201
  %t202 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t195, ptr %t197, ptr %t200, ptr %t202, i32 1, i32 0)
  br label %bb49
bb49:
  %t203 = load i32, ptr %t13
  %t204 = icmp slt i32 %t203, 0
  br i1 %t204, label %L10320, label %arith_if_zero39
arith_if_zero39:
  %t205 = icmp eq i32 %t203, 0
  br i1 %t205, label %L331, label %L20320
L10320:
  %t206 = load i32, ptr %t10
  %t207 = add i32 %t206, 1
  store i32 %t207, ptr %t10
  br label %bb51
bb51:
  %t208 = load i32, ptr %t9
  %t209 = load i32, ptr %t15
  %t210 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t211 = alloca i32, i32 1
  %t212 = getelementptr i32, ptr %t211, i32 0
  store i32 %t209, ptr %t212
  %t213 = alloca ptr, i32 1
  %t214 = getelementptr ptr, ptr %t213, i32 0
  store ptr %t212, ptr %t214
  %t215 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t208, ptr %t210, ptr %t213, ptr %t215, i32 1, i32 0)
  br label %bb52
bb52:
  br label %L331
L20320:
  %t216 = load i32, ptr %t11
  %t217 = add i32 %t216, 1
  store i32 %t217, ptr %t11
  br label %bb54
bb54:
  %t218 = load i32, ptr %t9
  %t219 = load i32, ptr %t15
  %t220 = load i32, ptr %t16
  %t221 = load i32, ptr %t17
  %t222 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t223 = alloca i32, i32 3
  %t224 = getelementptr i32, ptr %t223, i32 0
  store i32 %t219, ptr %t224
  %t225 = getelementptr i32, ptr %t223, i32 1
  store i32 %t220, ptr %t225
  %t226 = getelementptr i32, ptr %t223, i32 2
  store i32 %t221, ptr %t226
  %t227 = alloca ptr, i32 3
  %t228 = getelementptr ptr, ptr %t227, i32 0
  store ptr %t224, ptr %t228
  %t229 = getelementptr ptr, ptr %t227, i32 1
  store ptr %t225, ptr %t229
  %t230 = getelementptr ptr, ptr %t227, i32 2
  store ptr %t226, ptr %t230
  %t231 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t218, ptr %t222, ptr %t227, ptr %t231, i32 3, i32 0)
  br label %L331
L331:
  br label %bb56
bb56:
  store i32 33, ptr %t15
  %t232 = load i32, ptr %t13
  %t233 = icmp slt i32 %t232, 0
  br i1 %t233, label %L30330, label %arith_if_zero40
arith_if_zero40:
  %t234 = icmp eq i32 %t232, 0
  br i1 %t234, label %L330, label %L30330
L330:
  br label %bb59
bb59:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t235 = sext i32 4 to i64
  %t236 = sub i64 %t235, 1
  %t237 = mul i64 %t236, 1
  %t238 = add i64 0, %t237
  %t239 = getelementptr i8, ptr %t0, i64 %t238
  %t240 = alloca i8
  %t241 = getelementptr i8, ptr %t240, i32 0
  store i8 55, ptr %t241
  %t242 = alloca i32
  store i32 0, ptr %t242
  br label %str_loop_cond41
str_loop_cond41:
  %t243 = load i32, ptr %t242
  %t244 = icmp slt i32 %t243, 1
  br i1 %t244, label %str_loop_body42, label %str_loop_end46
str_loop_body42:
  %t245 = icmp slt i32 %t243, 1
  br i1 %t245, label %str_copy43, label %str_pad44
str_copy43:
  %t246 = getelementptr i8, ptr %t240, i32 %t243
  %t247 = load i8, ptr %t246
  %t248 = getelementptr i8, ptr %t239, i32 %t243
  store i8 %t247, ptr %t248
  br label %str_loop_inc45
str_pad44:
  %t249 = getelementptr i8, ptr %t239, i32 %t243
  store i8 32, ptr %t249
  br label %str_loop_inc45
str_loop_inc45:
  %t250 = add i32 %t243, 1
  store i32 %t250, ptr %t242
  br label %str_loop_cond41
str_loop_end46:
  %t251 = sext i32 4 to i64
  %t252 = sub i64 %t251, 1
  %t253 = mul i64 %t252, 1
  %t254 = add i64 0, %t253
  %t255 = getelementptr i8, ptr %t0, i64 %t254
  %t256 = alloca i8
  %t257 = getelementptr i8, ptr %t256, i32 0
  store i8 55, ptr %t257
  %t258 = call i32 @col6forge_char_compare(ptr %t255, i32 1, ptr %t256, i32 1)
  %t259 = icmp eq i32 %t258, 0
  br i1 %t259, label %if_then47, label %L40330
if_then47:
  store i32 1, ptr %t16
  br label %L40330
L40330:
  %t260 = load i32, ptr %t16
  %t261 = sub i32 %t260, 1
  %t262 = icmp slt i32 %t261, 0
  br i1 %t262, label %L20330, label %arith_if_zero48
arith_if_zero48:
  %t263 = icmp eq i32 %t261, 0
  br i1 %t263, label %L10330, label %L20330
L30330:
  %t264 = load i32, ptr %t12
  %t265 = add i32 %t264, 1
  store i32 %t265, ptr %t12
  br label %bb65
bb65:
  %t266 = load i32, ptr %t9
  %t267 = load i32, ptr %t15
  %t268 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t269 = alloca i32, i32 1
  %t270 = getelementptr i32, ptr %t269, i32 0
  store i32 %t267, ptr %t270
  %t271 = alloca ptr, i32 1
  %t272 = getelementptr ptr, ptr %t271, i32 0
  store ptr %t270, ptr %t272
  %t273 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t266, ptr %t268, ptr %t271, ptr %t273, i32 1, i32 0)
  br label %bb66
bb66:
  %t274 = load i32, ptr %t13
  %t275 = icmp slt i32 %t274, 0
  br i1 %t275, label %L10330, label %arith_if_zero49
arith_if_zero49:
  %t276 = icmp eq i32 %t274, 0
  br i1 %t276, label %L341, label %L20330
L10330:
  %t277 = load i32, ptr %t10
  %t278 = add i32 %t277, 1
  store i32 %t278, ptr %t10
  br label %bb68
bb68:
  %t279 = load i32, ptr %t9
  %t280 = load i32, ptr %t15
  %t281 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t282 = alloca i32, i32 1
  %t283 = getelementptr i32, ptr %t282, i32 0
  store i32 %t280, ptr %t283
  %t284 = alloca ptr, i32 1
  %t285 = getelementptr ptr, ptr %t284, i32 0
  store ptr %t283, ptr %t285
  %t286 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t279, ptr %t281, ptr %t284, ptr %t286, i32 1, i32 0)
  br label %bb69
bb69:
  br label %L341
L20330:
  %t287 = load i32, ptr %t11
  %t288 = add i32 %t287, 1
  store i32 %t288, ptr %t11
  br label %bb71
bb71:
  %t289 = load i32, ptr %t9
  %t290 = load i32, ptr %t15
  %t291 = load i32, ptr %t16
  %t292 = load i32, ptr %t17
  %t293 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t294 = alloca i32, i32 3
  %t295 = getelementptr i32, ptr %t294, i32 0
  store i32 %t290, ptr %t295
  %t296 = getelementptr i32, ptr %t294, i32 1
  store i32 %t291, ptr %t296
  %t297 = getelementptr i32, ptr %t294, i32 2
  store i32 %t292, ptr %t297
  %t298 = alloca ptr, i32 3
  %t299 = getelementptr ptr, ptr %t298, i32 0
  store ptr %t295, ptr %t299
  %t300 = getelementptr ptr, ptr %t298, i32 1
  store ptr %t296, ptr %t300
  %t301 = getelementptr ptr, ptr %t298, i32 2
  store ptr %t297, ptr %t301
  %t302 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t289, ptr %t293, ptr %t298, ptr %t302, i32 3, i32 0)
  br label %L341
L341:
  br label %bb73
bb73:
  store i32 34, ptr %t15
  %t303 = load i32, ptr %t13
  %t304 = icmp slt i32 %t303, 0
  br i1 %t304, label %L30340, label %arith_if_zero50
arith_if_zero50:
  %t305 = icmp eq i32 %t303, 0
  br i1 %t305, label %L340, label %L30340
L340:
  br label %bb76
bb76:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t306 = alloca i8
  %t307 = getelementptr i8, ptr %t306, i32 0
  store i8 86, ptr %t307
  %t308 = alloca i32
  store i32 0, ptr %t308
  br label %str_loop_cond51
str_loop_cond51:
  %t309 = load i32, ptr %t308
  %t310 = icmp slt i32 %t309, 1
  br i1 %t310, label %str_loop_body52, label %str_loop_end56
str_loop_body52:
  %t311 = icmp slt i32 %t309, 1
  br i1 %t311, label %str_copy53, label %str_pad54
str_copy53:
  %t312 = getelementptr i8, ptr %t306, i32 %t309
  %t313 = load i8, ptr %t312
  %t314 = getelementptr i8, ptr %t1, i32 %t309
  store i8 %t313, ptr %t314
  br label %str_loop_inc55
str_pad54:
  %t315 = getelementptr i8, ptr %t1, i32 %t309
  store i8 32, ptr %t315
  br label %str_loop_inc55
str_loop_inc55:
  %t316 = add i32 %t309, 1
  store i32 %t316, ptr %t308
  br label %str_loop_cond51
str_loop_end56:
  %t317 = sext i32 2 to i64
  %t318 = sub i64 %t317, 1
  %t319 = mul i64 %t318, 1
  %t320 = add i64 0, %t319
  %t321 = getelementptr i8, ptr %t2, i64 %t320
  %t322 = alloca i32
  store i32 0, ptr %t322
  br label %str_loop_cond57
str_loop_cond57:
  %t323 = load i32, ptr %t322
  %t324 = icmp slt i32 %t323, 1
  br i1 %t324, label %str_loop_body58, label %str_loop_end62
str_loop_body58:
  %t325 = icmp slt i32 %t323, 1
  br i1 %t325, label %str_copy59, label %str_pad60
str_copy59:
  %t326 = getelementptr i8, ptr %t1, i32 %t323
  %t327 = load i8, ptr %t326
  %t328 = getelementptr i8, ptr %t321, i32 %t323
  store i8 %t327, ptr %t328
  br label %str_loop_inc61
str_pad60:
  %t329 = getelementptr i8, ptr %t321, i32 %t323
  store i8 32, ptr %t329
  br label %str_loop_inc61
str_loop_inc61:
  %t330 = add i32 %t323, 1
  store i32 %t330, ptr %t322
  br label %str_loop_cond57
str_loop_end62:
  %t331 = sext i32 2 to i64
  %t332 = sub i64 %t331, 1
  %t333 = mul i64 %t332, 1
  %t334 = add i64 0, %t333
  %t335 = getelementptr i8, ptr %t2, i64 %t334
  %t336 = alloca i8
  %t337 = getelementptr i8, ptr %t336, i32 0
  store i8 86, ptr %t337
  %t338 = call i32 @col6forge_char_compare(ptr %t335, i32 1, ptr %t336, i32 1)
  %t339 = icmp eq i32 %t338, 0
  br i1 %t339, label %if_then63, label %L40340
if_then63:
  store i32 1, ptr %t16
  br label %L40340
L40340:
  %t340 = load i32, ptr %t16
  %t341 = sub i32 %t340, 1
  %t342 = icmp slt i32 %t341, 0
  br i1 %t342, label %L20340, label %arith_if_zero64
arith_if_zero64:
  %t343 = icmp eq i32 %t341, 0
  br i1 %t343, label %L10340, label %L20340
L30340:
  %t344 = load i32, ptr %t12
  %t345 = add i32 %t344, 1
  store i32 %t345, ptr %t12
  br label %bb83
bb83:
  %t346 = load i32, ptr %t9
  %t347 = load i32, ptr %t15
  %t348 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t349 = alloca i32, i32 1
  %t350 = getelementptr i32, ptr %t349, i32 0
  store i32 %t347, ptr %t350
  %t351 = alloca ptr, i32 1
  %t352 = getelementptr ptr, ptr %t351, i32 0
  store ptr %t350, ptr %t352
  %t353 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t346, ptr %t348, ptr %t351, ptr %t353, i32 1, i32 0)
  br label %bb84
bb84:
  %t354 = load i32, ptr %t13
  %t355 = icmp slt i32 %t354, 0
  br i1 %t355, label %L10340, label %arith_if_zero65
arith_if_zero65:
  %t356 = icmp eq i32 %t354, 0
  br i1 %t356, label %L351, label %L20340
L10340:
  %t357 = load i32, ptr %t10
  %t358 = add i32 %t357, 1
  store i32 %t358, ptr %t10
  br label %bb86
bb86:
  %t359 = load i32, ptr %t9
  %t360 = load i32, ptr %t15
  %t361 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t362 = alloca i32, i32 1
  %t363 = getelementptr i32, ptr %t362, i32 0
  store i32 %t360, ptr %t363
  %t364 = alloca ptr, i32 1
  %t365 = getelementptr ptr, ptr %t364, i32 0
  store ptr %t363, ptr %t365
  %t366 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t359, ptr %t361, ptr %t364, ptr %t366, i32 1, i32 0)
  br label %bb87
bb87:
  br label %L351
L20340:
  %t367 = load i32, ptr %t11
  %t368 = add i32 %t367, 1
  store i32 %t368, ptr %t11
  br label %bb89
bb89:
  %t369 = load i32, ptr %t9
  %t370 = load i32, ptr %t15
  %t371 = load i32, ptr %t16
  %t372 = load i32, ptr %t17
  %t373 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t374 = alloca i32, i32 3
  %t375 = getelementptr i32, ptr %t374, i32 0
  store i32 %t370, ptr %t375
  %t376 = getelementptr i32, ptr %t374, i32 1
  store i32 %t371, ptr %t376
  %t377 = getelementptr i32, ptr %t374, i32 2
  store i32 %t372, ptr %t377
  %t378 = alloca ptr, i32 3
  %t379 = getelementptr ptr, ptr %t378, i32 0
  store ptr %t375, ptr %t379
  %t380 = getelementptr ptr, ptr %t378, i32 1
  store ptr %t376, ptr %t380
  %t381 = getelementptr ptr, ptr %t378, i32 2
  store ptr %t377, ptr %t381
  %t382 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t369, ptr %t373, ptr %t378, ptr %t382, i32 3, i32 0)
  br label %L351
L351:
  br label %bb91
bb91:
  store i32 35, ptr %t15
  %t383 = load i32, ptr %t13
  %t384 = icmp slt i32 %t383, 0
  br i1 %t384, label %L30350, label %arith_if_zero66
arith_if_zero66:
  %t385 = icmp eq i32 %t383, 0
  br i1 %t385, label %L350, label %L30350
L350:
  br label %bb94
bb94:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t386 = alloca i8
  %t387 = getelementptr i8, ptr %t386, i32 0
  store i8 43, ptr %t387
  %t388 = alloca i32
  store i32 0, ptr %t388
  br label %str_loop_cond67
str_loop_cond67:
  %t389 = load i32, ptr %t388
  %t390 = icmp slt i32 %t389, 1
  br i1 %t390, label %str_loop_body68, label %str_loop_end72
str_loop_body68:
  %t391 = icmp slt i32 %t389, 1
  br i1 %t391, label %str_copy69, label %str_pad70
str_copy69:
  %t392 = getelementptr i8, ptr %t386, i32 %t389
  %t393 = load i8, ptr %t392
  %t394 = getelementptr i8, ptr %t1, i32 %t389
  store i8 %t393, ptr %t394
  br label %str_loop_inc71
str_pad70:
  %t395 = getelementptr i8, ptr %t1, i32 %t389
  store i8 32, ptr %t395
  br label %str_loop_inc71
str_loop_inc71:
  %t396 = add i32 %t389, 1
  store i32 %t396, ptr %t388
  br label %str_loop_cond67
str_loop_end72:
  %t397 = sext i32 3 to i64
  %t398 = sub i64 %t397, 1
  %t399 = mul i64 %t398, 1
  %t400 = add i64 0, %t399
  %t401 = getelementptr i8, ptr %t2, i64 %t400
  %t402 = alloca i32
  store i32 0, ptr %t402
  br label %str_loop_cond73
str_loop_cond73:
  %t403 = load i32, ptr %t402
  %t404 = icmp slt i32 %t403, 1
  br i1 %t404, label %str_loop_body74, label %str_loop_end78
str_loop_body74:
  %t405 = icmp slt i32 %t403, 1
  br i1 %t405, label %str_copy75, label %str_pad76
str_copy75:
  %t406 = getelementptr i8, ptr %t1, i32 %t403
  %t407 = load i8, ptr %t406
  %t408 = getelementptr i8, ptr %t401, i32 %t403
  store i8 %t407, ptr %t408
  br label %str_loop_inc77
str_pad76:
  %t409 = getelementptr i8, ptr %t401, i32 %t403
  store i8 32, ptr %t409
  br label %str_loop_inc77
str_loop_inc77:
  %t410 = add i32 %t403, 1
  store i32 %t410, ptr %t402
  br label %str_loop_cond73
str_loop_end78:
  %t411 = sext i32 3 to i64
  %t412 = sub i64 %t411, 1
  %t413 = mul i64 %t412, 1
  %t414 = add i64 0, %t413
  %t415 = getelementptr i8, ptr %t2, i64 %t414
  %t416 = alloca i8
  %t417 = getelementptr i8, ptr %t416, i32 0
  store i8 43, ptr %t417
  %t418 = call i32 @col6forge_char_compare(ptr %t415, i32 1, ptr %t416, i32 1)
  %t419 = icmp eq i32 %t418, 0
  br i1 %t419, label %if_then79, label %L40350
if_then79:
  store i32 1, ptr %t16
  br label %L40350
L40350:
  %t420 = load i32, ptr %t16
  %t421 = sub i32 %t420, 1
  %t422 = icmp slt i32 %t421, 0
  br i1 %t422, label %L20350, label %arith_if_zero80
arith_if_zero80:
  %t423 = icmp eq i32 %t421, 0
  br i1 %t423, label %L10350, label %L20350
L30350:
  %t424 = load i32, ptr %t12
  %t425 = add i32 %t424, 1
  store i32 %t425, ptr %t12
  br label %bb101
bb101:
  %t426 = load i32, ptr %t9
  %t427 = load i32, ptr %t15
  %t428 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t429 = alloca i32, i32 1
  %t430 = getelementptr i32, ptr %t429, i32 0
  store i32 %t427, ptr %t430
  %t431 = alloca ptr, i32 1
  %t432 = getelementptr ptr, ptr %t431, i32 0
  store ptr %t430, ptr %t432
  %t433 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t426, ptr %t428, ptr %t431, ptr %t433, i32 1, i32 0)
  br label %bb102
bb102:
  %t434 = load i32, ptr %t13
  %t435 = icmp slt i32 %t434, 0
  br i1 %t435, label %L10350, label %arith_if_zero81
arith_if_zero81:
  %t436 = icmp eq i32 %t434, 0
  br i1 %t436, label %L361, label %L20350
L10350:
  %t437 = load i32, ptr %t10
  %t438 = add i32 %t437, 1
  store i32 %t438, ptr %t10
  br label %bb104
bb104:
  %t439 = load i32, ptr %t9
  %t440 = load i32, ptr %t15
  %t441 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t442 = alloca i32, i32 1
  %t443 = getelementptr i32, ptr %t442, i32 0
  store i32 %t440, ptr %t443
  %t444 = alloca ptr, i32 1
  %t445 = getelementptr ptr, ptr %t444, i32 0
  store ptr %t443, ptr %t445
  %t446 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t439, ptr %t441, ptr %t444, ptr %t446, i32 1, i32 0)
  br label %bb105
bb105:
  br label %L361
L20350:
  %t447 = load i32, ptr %t11
  %t448 = add i32 %t447, 1
  store i32 %t448, ptr %t11
  br label %bb107
bb107:
  %t449 = load i32, ptr %t9
  %t450 = load i32, ptr %t15
  %t451 = load i32, ptr %t16
  %t452 = load i32, ptr %t17
  %t453 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t454 = alloca i32, i32 3
  %t455 = getelementptr i32, ptr %t454, i32 0
  store i32 %t450, ptr %t455
  %t456 = getelementptr i32, ptr %t454, i32 1
  store i32 %t451, ptr %t456
  %t457 = getelementptr i32, ptr %t454, i32 2
  store i32 %t452, ptr %t457
  %t458 = alloca ptr, i32 3
  %t459 = getelementptr ptr, ptr %t458, i32 0
  store ptr %t455, ptr %t459
  %t460 = getelementptr ptr, ptr %t458, i32 1
  store ptr %t456, ptr %t460
  %t461 = getelementptr ptr, ptr %t458, i32 2
  store ptr %t457, ptr %t461
  %t462 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t449, ptr %t453, ptr %t458, ptr %t462, i32 3, i32 0)
  br label %L361
L361:
  br label %bb109
bb109:
  store i32 36, ptr %t15
  %t463 = load i32, ptr %t13
  %t464 = icmp slt i32 %t463, 0
  br i1 %t464, label %L30360, label %arith_if_zero82
arith_if_zero82:
  %t465 = icmp eq i32 %t463, 0
  br i1 %t465, label %L360, label %L30360
L360:
  br label %bb112
bb112:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t466 = alloca i8
  %t467 = getelementptr i8, ptr %t466, i32 0
  store i8 55, ptr %t467
  %t468 = alloca i32
  store i32 0, ptr %t468
  br label %str_loop_cond83
str_loop_cond83:
  %t469 = load i32, ptr %t468
  %t470 = icmp slt i32 %t469, 1
  br i1 %t470, label %str_loop_body84, label %str_loop_end88
str_loop_body84:
  %t471 = icmp slt i32 %t469, 1
  br i1 %t471, label %str_copy85, label %str_pad86
str_copy85:
  %t472 = getelementptr i8, ptr %t466, i32 %t469
  %t473 = load i8, ptr %t472
  %t474 = getelementptr i8, ptr %t1, i32 %t469
  store i8 %t473, ptr %t474
  br label %str_loop_inc87
str_pad86:
  %t475 = getelementptr i8, ptr %t1, i32 %t469
  store i8 32, ptr %t475
  br label %str_loop_inc87
str_loop_inc87:
  %t476 = add i32 %t469, 1
  store i32 %t476, ptr %t468
  br label %str_loop_cond83
str_loop_end88:
  %t477 = sext i32 4 to i64
  %t478 = sub i64 %t477, 1
  %t479 = mul i64 %t478, 1
  %t480 = add i64 0, %t479
  %t481 = getelementptr i8, ptr %t2, i64 %t480
  %t482 = alloca i32
  store i32 0, ptr %t482
  br label %str_loop_cond89
str_loop_cond89:
  %t483 = load i32, ptr %t482
  %t484 = icmp slt i32 %t483, 1
  br i1 %t484, label %str_loop_body90, label %str_loop_end94
str_loop_body90:
  %t485 = icmp slt i32 %t483, 1
  br i1 %t485, label %str_copy91, label %str_pad92
str_copy91:
  %t486 = getelementptr i8, ptr %t1, i32 %t483
  %t487 = load i8, ptr %t486
  %t488 = getelementptr i8, ptr %t481, i32 %t483
  store i8 %t487, ptr %t488
  br label %str_loop_inc93
str_pad92:
  %t489 = getelementptr i8, ptr %t481, i32 %t483
  store i8 32, ptr %t489
  br label %str_loop_inc93
str_loop_inc93:
  %t490 = add i32 %t483, 1
  store i32 %t490, ptr %t482
  br label %str_loop_cond89
str_loop_end94:
  %t491 = sext i32 4 to i64
  %t492 = sub i64 %t491, 1
  %t493 = mul i64 %t492, 1
  %t494 = add i64 0, %t493
  %t495 = getelementptr i8, ptr %t2, i64 %t494
  %t496 = alloca i8
  %t497 = getelementptr i8, ptr %t496, i32 0
  store i8 55, ptr %t497
  %t498 = call i32 @col6forge_char_compare(ptr %t495, i32 1, ptr %t496, i32 1)
  %t499 = icmp eq i32 %t498, 0
  br i1 %t499, label %if_then95, label %L40360
if_then95:
  store i32 1, ptr %t16
  br label %L40360
L40360:
  %t500 = load i32, ptr %t16
  %t501 = sub i32 %t500, 1
  %t502 = icmp slt i32 %t501, 0
  br i1 %t502, label %L20360, label %arith_if_zero96
arith_if_zero96:
  %t503 = icmp eq i32 %t501, 0
  br i1 %t503, label %L10360, label %L20360
L30360:
  %t504 = load i32, ptr %t12
  %t505 = add i32 %t504, 1
  store i32 %t505, ptr %t12
  br label %bb119
bb119:
  %t506 = load i32, ptr %t9
  %t507 = load i32, ptr %t15
  %t508 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t509 = alloca i32, i32 1
  %t510 = getelementptr i32, ptr %t509, i32 0
  store i32 %t507, ptr %t510
  %t511 = alloca ptr, i32 1
  %t512 = getelementptr ptr, ptr %t511, i32 0
  store ptr %t510, ptr %t512
  %t513 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t506, ptr %t508, ptr %t511, ptr %t513, i32 1, i32 0)
  br label %bb120
bb120:
  %t514 = load i32, ptr %t13
  %t515 = icmp slt i32 %t514, 0
  br i1 %t515, label %L10360, label %arith_if_zero97
arith_if_zero97:
  %t516 = icmp eq i32 %t514, 0
  br i1 %t516, label %L371, label %L20360
L10360:
  %t517 = load i32, ptr %t10
  %t518 = add i32 %t517, 1
  store i32 %t518, ptr %t10
  br label %bb122
bb122:
  %t519 = load i32, ptr %t9
  %t520 = load i32, ptr %t15
  %t521 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t522 = alloca i32, i32 1
  %t523 = getelementptr i32, ptr %t522, i32 0
  store i32 %t520, ptr %t523
  %t524 = alloca ptr, i32 1
  %t525 = getelementptr ptr, ptr %t524, i32 0
  store ptr %t523, ptr %t525
  %t526 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t519, ptr %t521, ptr %t524, ptr %t526, i32 1, i32 0)
  br label %bb123
bb123:
  br label %L371
L20360:
  %t527 = load i32, ptr %t11
  %t528 = add i32 %t527, 1
  store i32 %t528, ptr %t11
  br label %bb125
bb125:
  %t529 = load i32, ptr %t9
  %t530 = load i32, ptr %t15
  %t531 = load i32, ptr %t16
  %t532 = load i32, ptr %t17
  %t533 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t534 = alloca i32, i32 3
  %t535 = getelementptr i32, ptr %t534, i32 0
  store i32 %t530, ptr %t535
  %t536 = getelementptr i32, ptr %t534, i32 1
  store i32 %t531, ptr %t536
  %t537 = getelementptr i32, ptr %t534, i32 2
  store i32 %t532, ptr %t537
  %t538 = alloca ptr, i32 3
  %t539 = getelementptr ptr, ptr %t538, i32 0
  store ptr %t535, ptr %t539
  %t540 = getelementptr ptr, ptr %t538, i32 1
  store ptr %t536, ptr %t540
  %t541 = getelementptr ptr, ptr %t538, i32 2
  store ptr %t537, ptr %t541
  %t542 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t529, ptr %t533, ptr %t538, ptr %t542, i32 3, i32 0)
  br label %L371
L371:
  br label %bb127
bb127:
  store i32 37, ptr %t15
  %t543 = load i32, ptr %t13
  %t544 = icmp slt i32 %t543, 0
  br i1 %t544, label %L30370, label %arith_if_zero98
arith_if_zero98:
  %t545 = icmp eq i32 %t543, 0
  br i1 %t545, label %L370, label %L30370
L370:
  br label %bb130
bb130:
  store i32 1, ptr %t16
  store i32 6, ptr %t17
  %t546 = sext i32 1 to i64
  %t547 = sub i64 %t546, 1
  %t548 = mul i64 %t547, 1
  %t549 = add i64 0, %t548
  %t550 = getelementptr i8, ptr %t0, i64 %t549
  %t551 = alloca i8
  %t552 = getelementptr i8, ptr %t551, i32 0
  store i8 86, ptr %t552
  %t553 = alloca i32
  store i32 0, ptr %t553
  br label %str_loop_cond99
str_loop_cond99:
  %t554 = load i32, ptr %t553
  %t555 = icmp slt i32 %t554, 1
  br i1 %t555, label %str_loop_body100, label %str_loop_end104
str_loop_body100:
  %t556 = icmp slt i32 %t554, 1
  br i1 %t556, label %str_copy101, label %str_pad102
str_copy101:
  %t557 = getelementptr i8, ptr %t551, i32 %t554
  %t558 = load i8, ptr %t557
  %t559 = getelementptr i8, ptr %t550, i32 %t554
  store i8 %t558, ptr %t559
  br label %str_loop_inc103
str_pad102:
  %t560 = getelementptr i8, ptr %t550, i32 %t554
  store i8 32, ptr %t560
  br label %str_loop_inc103
str_loop_inc103:
  %t561 = add i32 %t554, 1
  store i32 %t561, ptr %t553
  br label %str_loop_cond99
str_loop_end104:
  %t562 = sext i32 1 to i64
  %t563 = sub i64 %t562, 1
  %t564 = mul i64 %t563, 1
  %t565 = add i64 0, %t564
  %t566 = getelementptr i8, ptr %t2, i64 %t565
  %t567 = sext i32 1 to i64
  %t568 = sub i64 %t567, 1
  %t569 = mul i64 %t568, 1
  %t570 = add i64 0, %t569
  %t571 = getelementptr i8, ptr %t0, i64 %t570
  %t572 = alloca i32
  store i32 0, ptr %t572
  br label %str_loop_cond105
str_loop_cond105:
  %t573 = load i32, ptr %t572
  %t574 = icmp slt i32 %t573, 1
  br i1 %t574, label %str_loop_body106, label %str_loop_end110
str_loop_body106:
  %t575 = icmp slt i32 %t573, 1
  br i1 %t575, label %str_copy107, label %str_pad108
str_copy107:
  %t576 = getelementptr i8, ptr %t571, i32 %t573
  %t577 = load i8, ptr %t576
  %t578 = getelementptr i8, ptr %t566, i32 %t573
  store i8 %t577, ptr %t578
  br label %str_loop_inc109
str_pad108:
  %t579 = getelementptr i8, ptr %t566, i32 %t573
  store i8 32, ptr %t579
  br label %str_loop_inc109
str_loop_inc109:
  %t580 = add i32 %t573, 1
  store i32 %t580, ptr %t572
  br label %str_loop_cond105
str_loop_end110:
  %t581 = sext i32 1 to i64
  %t582 = sub i64 %t581, 1
  %t583 = mul i64 %t582, 1
  %t584 = add i64 0, %t583
  %t585 = getelementptr i8, ptr %t2, i64 %t584
  %t586 = alloca i8
  %t587 = getelementptr i8, ptr %t586, i32 0
  store i8 86, ptr %t587
  %t588 = call i32 @col6forge_char_compare(ptr %t585, i32 1, ptr %t586, i32 1)
  %t589 = icmp eq i32 %t588, 0
  br i1 %t589, label %if_then111, label %bb135
if_then111:
  %t590 = load i32, ptr %t16
  %t591 = mul i32 %t590, 2
  store i32 %t591, ptr %t16
  br label %bb135
bb135:
  %t592 = sext i32 1 to i64
  %t593 = sub i64 %t592, 1
  %t594 = mul i64 %t593, 1
  %t595 = add i64 0, %t594
  %t596 = getelementptr i8, ptr %t0, i64 %t595
  %t597 = alloca i8
  %t598 = getelementptr i8, ptr %t597, i32 0
  store i8 86, ptr %t598
  %t599 = call i32 @col6forge_char_compare(ptr %t596, i32 1, ptr %t597, i32 1)
  %t600 = icmp eq i32 %t599, 0
  br i1 %t600, label %if_then112, label %L40370
if_then112:
  %t601 = load i32, ptr %t16
  %t602 = mul i32 %t601, 3
  store i32 %t602, ptr %t16
  br label %L40370
L40370:
  %t603 = load i32, ptr %t16
  %t604 = sub i32 %t603, 6
  %t605 = icmp slt i32 %t604, 0
  br i1 %t605, label %L20370, label %arith_if_zero113
arith_if_zero113:
  %t606 = icmp eq i32 %t604, 0
  br i1 %t606, label %L10370, label %L20370
L30370:
  %t607 = load i32, ptr %t12
  %t608 = add i32 %t607, 1
  store i32 %t608, ptr %t12
  br label %bb138
bb138:
  %t609 = load i32, ptr %t9
  %t610 = load i32, ptr %t15
  %t611 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t612 = alloca i32, i32 1
  %t613 = getelementptr i32, ptr %t612, i32 0
  store i32 %t610, ptr %t613
  %t614 = alloca ptr, i32 1
  %t615 = getelementptr ptr, ptr %t614, i32 0
  store ptr %t613, ptr %t615
  %t616 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t609, ptr %t611, ptr %t614, ptr %t616, i32 1, i32 0)
  br label %bb139
bb139:
  %t617 = load i32, ptr %t13
  %t618 = icmp slt i32 %t617, 0
  br i1 %t618, label %L10370, label %arith_if_zero114
arith_if_zero114:
  %t619 = icmp eq i32 %t617, 0
  br i1 %t619, label %L381, label %L20370
L10370:
  %t620 = load i32, ptr %t10
  %t621 = add i32 %t620, 1
  store i32 %t621, ptr %t10
  br label %bb141
bb141:
  %t622 = load i32, ptr %t9
  %t623 = load i32, ptr %t15
  %t624 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t625 = alloca i32, i32 1
  %t626 = getelementptr i32, ptr %t625, i32 0
  store i32 %t623, ptr %t626
  %t627 = alloca ptr, i32 1
  %t628 = getelementptr ptr, ptr %t627, i32 0
  store ptr %t626, ptr %t628
  %t629 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t622, ptr %t624, ptr %t627, ptr %t629, i32 1, i32 0)
  br label %bb142
bb142:
  br label %L381
L20370:
  %t630 = load i32, ptr %t11
  %t631 = add i32 %t630, 1
  store i32 %t631, ptr %t11
  br label %bb144
bb144:
  %t632 = load i32, ptr %t9
  %t633 = load i32, ptr %t15
  %t634 = load i32, ptr %t16
  %t635 = load i32, ptr %t17
  %t636 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t637 = alloca i32, i32 3
  %t638 = getelementptr i32, ptr %t637, i32 0
  store i32 %t633, ptr %t638
  %t639 = getelementptr i32, ptr %t637, i32 1
  store i32 %t634, ptr %t639
  %t640 = getelementptr i32, ptr %t637, i32 2
  store i32 %t635, ptr %t640
  %t641 = alloca ptr, i32 3
  %t642 = getelementptr ptr, ptr %t641, i32 0
  store ptr %t638, ptr %t642
  %t643 = getelementptr ptr, ptr %t641, i32 1
  store ptr %t639, ptr %t643
  %t644 = getelementptr ptr, ptr %t641, i32 2
  store ptr %t640, ptr %t644
  %t645 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t632, ptr %t636, ptr %t641, ptr %t645, i32 3, i32 0)
  br label %L381
L381:
  br label %bb146
bb146:
  store i32 38, ptr %t15
  %t646 = load i32, ptr %t13
  %t647 = icmp slt i32 %t646, 0
  br i1 %t647, label %L30380, label %arith_if_zero115
arith_if_zero115:
  %t648 = icmp eq i32 %t646, 0
  br i1 %t648, label %L380, label %L30380
L380:
  br label %bb149
bb149:
  store i32 1, ptr %t16
  store i32 6, ptr %t17
  %t649 = sext i32 2 to i64
  %t650 = sub i64 %t649, 1
  %t651 = mul i64 %t650, 1
  %t652 = add i64 0, %t651
  %t653 = getelementptr i8, ptr %t0, i64 %t652
  %t654 = alloca i8
  %t655 = getelementptr i8, ptr %t654, i32 0
  store i8 43, ptr %t655
  %t656 = alloca i32
  store i32 0, ptr %t656
  br label %str_loop_cond116
str_loop_cond116:
  %t657 = load i32, ptr %t656
  %t658 = icmp slt i32 %t657, 1
  br i1 %t658, label %str_loop_body117, label %str_loop_end121
str_loop_body117:
  %t659 = icmp slt i32 %t657, 1
  br i1 %t659, label %str_copy118, label %str_pad119
str_copy118:
  %t660 = getelementptr i8, ptr %t654, i32 %t657
  %t661 = load i8, ptr %t660
  %t662 = getelementptr i8, ptr %t653, i32 %t657
  store i8 %t661, ptr %t662
  br label %str_loop_inc120
str_pad119:
  %t663 = getelementptr i8, ptr %t653, i32 %t657
  store i8 32, ptr %t663
  br label %str_loop_inc120
str_loop_inc120:
  %t664 = add i32 %t657, 1
  store i32 %t664, ptr %t656
  br label %str_loop_cond116
str_loop_end121:
  %t665 = sext i32 2 to i64
  %t666 = sub i64 %t665, 1
  %t667 = mul i64 %t666, 1
  %t668 = add i64 0, %t667
  %t669 = getelementptr i8, ptr %t2, i64 %t668
  %t670 = sext i32 2 to i64
  %t671 = sub i64 %t670, 1
  %t672 = mul i64 %t671, 1
  %t673 = add i64 0, %t672
  %t674 = getelementptr i8, ptr %t0, i64 %t673
  %t675 = alloca i32
  store i32 0, ptr %t675
  br label %str_loop_cond122
str_loop_cond122:
  %t676 = load i32, ptr %t675
  %t677 = icmp slt i32 %t676, 1
  br i1 %t677, label %str_loop_body123, label %str_loop_end127
str_loop_body123:
  %t678 = icmp slt i32 %t676, 1
  br i1 %t678, label %str_copy124, label %str_pad125
str_copy124:
  %t679 = getelementptr i8, ptr %t674, i32 %t676
  %t680 = load i8, ptr %t679
  %t681 = getelementptr i8, ptr %t669, i32 %t676
  store i8 %t680, ptr %t681
  br label %str_loop_inc126
str_pad125:
  %t682 = getelementptr i8, ptr %t669, i32 %t676
  store i8 32, ptr %t682
  br label %str_loop_inc126
str_loop_inc126:
  %t683 = add i32 %t676, 1
  store i32 %t683, ptr %t675
  br label %str_loop_cond122
str_loop_end127:
  %t684 = sext i32 2 to i64
  %t685 = sub i64 %t684, 1
  %t686 = mul i64 %t685, 1
  %t687 = add i64 0, %t686
  %t688 = getelementptr i8, ptr %t2, i64 %t687
  %t689 = alloca i8
  %t690 = getelementptr i8, ptr %t689, i32 0
  store i8 43, ptr %t690
  %t691 = call i32 @col6forge_char_compare(ptr %t688, i32 1, ptr %t689, i32 1)
  %t692 = icmp eq i32 %t691, 0
  br i1 %t692, label %if_then128, label %bb154
if_then128:
  %t693 = load i32, ptr %t16
  %t694 = mul i32 %t693, 2
  store i32 %t694, ptr %t16
  br label %bb154
bb154:
  %t695 = sext i32 2 to i64
  %t696 = sub i64 %t695, 1
  %t697 = mul i64 %t696, 1
  %t698 = add i64 0, %t697
  %t699 = getelementptr i8, ptr %t0, i64 %t698
  %t700 = alloca i8
  %t701 = getelementptr i8, ptr %t700, i32 0
  store i8 43, ptr %t701
  %t702 = call i32 @col6forge_char_compare(ptr %t699, i32 1, ptr %t700, i32 1)
  %t703 = icmp eq i32 %t702, 0
  br i1 %t703, label %if_then129, label %L40380
if_then129:
  %t704 = load i32, ptr %t16
  %t705 = mul i32 %t704, 3
  store i32 %t705, ptr %t16
  br label %L40380
L40380:
  %t706 = load i32, ptr %t16
  %t707 = sub i32 %t706, 6
  %t708 = icmp slt i32 %t707, 0
  br i1 %t708, label %L20380, label %arith_if_zero130
arith_if_zero130:
  %t709 = icmp eq i32 %t707, 0
  br i1 %t709, label %L10380, label %L20380
L30380:
  %t710 = load i32, ptr %t12
  %t711 = add i32 %t710, 1
  store i32 %t711, ptr %t12
  br label %bb157
bb157:
  %t712 = load i32, ptr %t9
  %t713 = load i32, ptr %t15
  %t714 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t715 = alloca i32, i32 1
  %t716 = getelementptr i32, ptr %t715, i32 0
  store i32 %t713, ptr %t716
  %t717 = alloca ptr, i32 1
  %t718 = getelementptr ptr, ptr %t717, i32 0
  store ptr %t716, ptr %t718
  %t719 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t712, ptr %t714, ptr %t717, ptr %t719, i32 1, i32 0)
  br label %bb158
bb158:
  %t720 = load i32, ptr %t13
  %t721 = icmp slt i32 %t720, 0
  br i1 %t721, label %L10380, label %arith_if_zero131
arith_if_zero131:
  %t722 = icmp eq i32 %t720, 0
  br i1 %t722, label %L391, label %L20380
L10380:
  %t723 = load i32, ptr %t10
  %t724 = add i32 %t723, 1
  store i32 %t724, ptr %t10
  br label %bb160
bb160:
  %t725 = load i32, ptr %t9
  %t726 = load i32, ptr %t15
  %t727 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t728 = alloca i32, i32 1
  %t729 = getelementptr i32, ptr %t728, i32 0
  store i32 %t726, ptr %t729
  %t730 = alloca ptr, i32 1
  %t731 = getelementptr ptr, ptr %t730, i32 0
  store ptr %t729, ptr %t731
  %t732 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t725, ptr %t727, ptr %t730, ptr %t732, i32 1, i32 0)
  br label %bb161
bb161:
  br label %L391
L20380:
  %t733 = load i32, ptr %t11
  %t734 = add i32 %t733, 1
  store i32 %t734, ptr %t11
  br label %bb163
bb163:
  %t735 = load i32, ptr %t9
  %t736 = load i32, ptr %t15
  %t737 = load i32, ptr %t16
  %t738 = load i32, ptr %t17
  %t739 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t740 = alloca i32, i32 3
  %t741 = getelementptr i32, ptr %t740, i32 0
  store i32 %t736, ptr %t741
  %t742 = getelementptr i32, ptr %t740, i32 1
  store i32 %t737, ptr %t742
  %t743 = getelementptr i32, ptr %t740, i32 2
  store i32 %t738, ptr %t743
  %t744 = alloca ptr, i32 3
  %t745 = getelementptr ptr, ptr %t744, i32 0
  store ptr %t741, ptr %t745
  %t746 = getelementptr ptr, ptr %t744, i32 1
  store ptr %t742, ptr %t746
  %t747 = getelementptr ptr, ptr %t744, i32 2
  store ptr %t743, ptr %t747
  %t748 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t735, ptr %t739, ptr %t744, ptr %t748, i32 3, i32 0)
  br label %L391
L391:
  br label %bb165
bb165:
  store i32 39, ptr %t15
  %t749 = load i32, ptr %t13
  %t750 = icmp slt i32 %t749, 0
  br i1 %t750, label %L30390, label %arith_if_zero132
arith_if_zero132:
  %t751 = icmp eq i32 %t749, 0
  br i1 %t751, label %L390, label %L30390
L390:
  br label %bb168
bb168:
  store i32 1, ptr %t16
  store i32 6, ptr %t17
  %t752 = sext i32 3 to i64
  %t753 = sub i64 %t752, 1
  %t754 = mul i64 %t753, 1
  %t755 = add i64 0, %t754
  %t756 = getelementptr i8, ptr %t0, i64 %t755
  %t757 = alloca i8
  %t758 = getelementptr i8, ptr %t757, i32 0
  store i8 55, ptr %t758
  %t759 = alloca i32
  store i32 0, ptr %t759
  br label %str_loop_cond133
str_loop_cond133:
  %t760 = load i32, ptr %t759
  %t761 = icmp slt i32 %t760, 1
  br i1 %t761, label %str_loop_body134, label %str_loop_end138
str_loop_body134:
  %t762 = icmp slt i32 %t760, 1
  br i1 %t762, label %str_copy135, label %str_pad136
str_copy135:
  %t763 = getelementptr i8, ptr %t757, i32 %t760
  %t764 = load i8, ptr %t763
  %t765 = getelementptr i8, ptr %t756, i32 %t760
  store i8 %t764, ptr %t765
  br label %str_loop_inc137
str_pad136:
  %t766 = getelementptr i8, ptr %t756, i32 %t760
  store i8 32, ptr %t766
  br label %str_loop_inc137
str_loop_inc137:
  %t767 = add i32 %t760, 1
  store i32 %t767, ptr %t759
  br label %str_loop_cond133
str_loop_end138:
  %t768 = sext i32 3 to i64
  %t769 = sub i64 %t768, 1
  %t770 = mul i64 %t769, 1
  %t771 = add i64 0, %t770
  %t772 = getelementptr i8, ptr %t2, i64 %t771
  %t773 = sext i32 3 to i64
  %t774 = sub i64 %t773, 1
  %t775 = mul i64 %t774, 1
  %t776 = add i64 0, %t775
  %t777 = getelementptr i8, ptr %t0, i64 %t776
  %t778 = alloca i32
  store i32 0, ptr %t778
  br label %str_loop_cond139
str_loop_cond139:
  %t779 = load i32, ptr %t778
  %t780 = icmp slt i32 %t779, 1
  br i1 %t780, label %str_loop_body140, label %str_loop_end144
str_loop_body140:
  %t781 = icmp slt i32 %t779, 1
  br i1 %t781, label %str_copy141, label %str_pad142
str_copy141:
  %t782 = getelementptr i8, ptr %t777, i32 %t779
  %t783 = load i8, ptr %t782
  %t784 = getelementptr i8, ptr %t772, i32 %t779
  store i8 %t783, ptr %t784
  br label %str_loop_inc143
str_pad142:
  %t785 = getelementptr i8, ptr %t772, i32 %t779
  store i8 32, ptr %t785
  br label %str_loop_inc143
str_loop_inc143:
  %t786 = add i32 %t779, 1
  store i32 %t786, ptr %t778
  br label %str_loop_cond139
str_loop_end144:
  %t787 = sext i32 3 to i64
  %t788 = sub i64 %t787, 1
  %t789 = mul i64 %t788, 1
  %t790 = add i64 0, %t789
  %t791 = getelementptr i8, ptr %t2, i64 %t790
  %t792 = alloca i8
  %t793 = getelementptr i8, ptr %t792, i32 0
  store i8 55, ptr %t793
  %t794 = call i32 @col6forge_char_compare(ptr %t791, i32 1, ptr %t792, i32 1)
  %t795 = icmp eq i32 %t794, 0
  br i1 %t795, label %if_then145, label %bb173
if_then145:
  %t796 = load i32, ptr %t16
  %t797 = mul i32 %t796, 2
  store i32 %t797, ptr %t16
  br label %bb173
bb173:
  %t798 = sext i32 3 to i64
  %t799 = sub i64 %t798, 1
  %t800 = mul i64 %t799, 1
  %t801 = add i64 0, %t800
  %t802 = getelementptr i8, ptr %t0, i64 %t801
  %t803 = alloca i8
  %t804 = getelementptr i8, ptr %t803, i32 0
  store i8 55, ptr %t804
  %t805 = call i32 @col6forge_char_compare(ptr %t802, i32 1, ptr %t803, i32 1)
  %t806 = icmp eq i32 %t805, 0
  br i1 %t806, label %if_then146, label %L40390
if_then146:
  %t807 = load i32, ptr %t16
  %t808 = mul i32 %t807, 3
  store i32 %t808, ptr %t16
  br label %L40390
L40390:
  %t809 = load i32, ptr %t16
  %t810 = sub i32 %t809, 6
  %t811 = icmp slt i32 %t810, 0
  br i1 %t811, label %L20390, label %arith_if_zero147
arith_if_zero147:
  %t812 = icmp eq i32 %t810, 0
  br i1 %t812, label %L10390, label %L20390
L30390:
  %t813 = load i32, ptr %t12
  %t814 = add i32 %t813, 1
  store i32 %t814, ptr %t12
  br label %bb176
bb176:
  %t815 = load i32, ptr %t9
  %t816 = load i32, ptr %t15
  %t817 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t818 = alloca i32, i32 1
  %t819 = getelementptr i32, ptr %t818, i32 0
  store i32 %t816, ptr %t819
  %t820 = alloca ptr, i32 1
  %t821 = getelementptr ptr, ptr %t820, i32 0
  store ptr %t819, ptr %t821
  %t822 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t815, ptr %t817, ptr %t820, ptr %t822, i32 1, i32 0)
  br label %bb177
bb177:
  %t823 = load i32, ptr %t13
  %t824 = icmp slt i32 %t823, 0
  br i1 %t824, label %L10390, label %arith_if_zero148
arith_if_zero148:
  %t825 = icmp eq i32 %t823, 0
  br i1 %t825, label %L401, label %L20390
L10390:
  %t826 = load i32, ptr %t10
  %t827 = add i32 %t826, 1
  store i32 %t827, ptr %t10
  br label %bb179
bb179:
  %t828 = load i32, ptr %t9
  %t829 = load i32, ptr %t15
  %t830 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t831 = alloca i32, i32 1
  %t832 = getelementptr i32, ptr %t831, i32 0
  store i32 %t829, ptr %t832
  %t833 = alloca ptr, i32 1
  %t834 = getelementptr ptr, ptr %t833, i32 0
  store ptr %t832, ptr %t834
  %t835 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t828, ptr %t830, ptr %t833, ptr %t835, i32 1, i32 0)
  br label %bb180
bb180:
  br label %L401
L20390:
  %t836 = load i32, ptr %t11
  %t837 = add i32 %t836, 1
  store i32 %t837, ptr %t11
  br label %bb182
bb182:
  %t838 = load i32, ptr %t9
  %t839 = load i32, ptr %t15
  %t840 = load i32, ptr %t16
  %t841 = load i32, ptr %t17
  %t842 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t843 = alloca i32, i32 3
  %t844 = getelementptr i32, ptr %t843, i32 0
  store i32 %t839, ptr %t844
  %t845 = getelementptr i32, ptr %t843, i32 1
  store i32 %t840, ptr %t845
  %t846 = getelementptr i32, ptr %t843, i32 2
  store i32 %t841, ptr %t846
  %t847 = alloca ptr, i32 3
  %t848 = getelementptr ptr, ptr %t847, i32 0
  store ptr %t844, ptr %t848
  %t849 = getelementptr ptr, ptr %t847, i32 1
  store ptr %t845, ptr %t849
  %t850 = getelementptr ptr, ptr %t847, i32 2
  store ptr %t846, ptr %t850
  %t851 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t838, ptr %t842, ptr %t847, ptr %t851, i32 3, i32 0)
  br label %L401
L401:
  br label %bb184
bb184:
  store i32 40, ptr %t15
  %t852 = load i32, ptr %t13
  %t853 = icmp slt i32 %t852, 0
  br i1 %t853, label %L30400, label %arith_if_zero149
arith_if_zero149:
  %t854 = icmp eq i32 %t852, 0
  br i1 %t854, label %L400, label %L30400
L400:
  br label %bb187
bb187:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t855 = sext i32 4 to i64
  %t856 = sub i64 %t855, 1
  %t857 = mul i64 %t856, 1
  %t858 = add i64 0, %t857
  %t859 = getelementptr i8, ptr %t0, i64 %t858
  %t860 = alloca i8
  %t861 = getelementptr i8, ptr %t860, i32 0
  store i8 88, ptr %t861
  %t862 = alloca i32
  store i32 0, ptr %t862
  br label %str_loop_cond150
str_loop_cond150:
  %t863 = load i32, ptr %t862
  %t864 = icmp slt i32 %t863, 1
  br i1 %t864, label %str_loop_body151, label %str_loop_end155
str_loop_body151:
  %t865 = icmp slt i32 %t863, 1
  br i1 %t865, label %str_copy152, label %str_pad153
str_copy152:
  %t866 = getelementptr i8, ptr %t860, i32 %t863
  %t867 = load i8, ptr %t866
  %t868 = getelementptr i8, ptr %t859, i32 %t863
  store i8 %t867, ptr %t868
  br label %str_loop_inc154
str_pad153:
  %t869 = getelementptr i8, ptr %t859, i32 %t863
  store i8 32, ptr %t869
  br label %str_loop_inc154
str_loop_inc154:
  %t870 = add i32 %t863, 1
  store i32 %t870, ptr %t862
  br label %str_loop_cond150
str_loop_end155:
  %t871 = sext i32 4 to i64
  %t872 = sub i64 %t871, 1
  %t873 = mul i64 %t872, 1
  %t874 = add i64 0, %t873
  %t875 = getelementptr i8, ptr %t0, i64 %t874
  %t876 = alloca i32
  store i32 0, ptr %t876
  br label %str_loop_cond156
str_loop_cond156:
  %t877 = load i32, ptr %t876
  %t878 = icmp slt i32 %t877, 1
  br i1 %t878, label %str_loop_body157, label %str_loop_end161
str_loop_body157:
  %t879 = icmp slt i32 %t877, 1
  br i1 %t879, label %str_copy158, label %str_pad159
str_copy158:
  %t880 = getelementptr i8, ptr %t875, i32 %t877
  %t881 = load i8, ptr %t880
  %t882 = getelementptr i8, ptr %t3, i32 %t877
  store i8 %t881, ptr %t882
  br label %str_loop_inc160
str_pad159:
  %t883 = getelementptr i8, ptr %t3, i32 %t877
  store i8 32, ptr %t883
  br label %str_loop_inc160
str_loop_inc160:
  %t884 = add i32 %t877, 1
  store i32 %t884, ptr %t876
  br label %str_loop_cond156
str_loop_end161:
  %t885 = alloca i8
  %t886 = getelementptr i8, ptr %t885, i32 0
  store i8 88, ptr %t886
  %t887 = call i32 @col6forge_char_compare(ptr %t3, i32 1, ptr %t885, i32 1)
  %t888 = icmp eq i32 %t887, 0
  br i1 %t888, label %if_then162, label %L40400
if_then162:
  store i32 1, ptr %t16
  br label %L40400
L40400:
  %t889 = load i32, ptr %t16
  %t890 = sub i32 %t889, 1
  %t891 = icmp slt i32 %t890, 0
  br i1 %t891, label %L20400, label %arith_if_zero163
arith_if_zero163:
  %t892 = icmp eq i32 %t890, 0
  br i1 %t892, label %L10400, label %L20400
L30400:
  %t893 = load i32, ptr %t12
  %t894 = add i32 %t893, 1
  store i32 %t894, ptr %t12
  br label %bb194
bb194:
  %t895 = load i32, ptr %t9
  %t896 = load i32, ptr %t15
  %t897 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t898 = alloca i32, i32 1
  %t899 = getelementptr i32, ptr %t898, i32 0
  store i32 %t896, ptr %t899
  %t900 = alloca ptr, i32 1
  %t901 = getelementptr ptr, ptr %t900, i32 0
  store ptr %t899, ptr %t901
  %t902 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t895, ptr %t897, ptr %t900, ptr %t902, i32 1, i32 0)
  br label %bb195
bb195:
  %t903 = load i32, ptr %t13
  %t904 = icmp slt i32 %t903, 0
  br i1 %t904, label %L10400, label %arith_if_zero164
arith_if_zero164:
  %t905 = icmp eq i32 %t903, 0
  br i1 %t905, label %L411, label %L20400
L10400:
  %t906 = load i32, ptr %t10
  %t907 = add i32 %t906, 1
  store i32 %t907, ptr %t10
  br label %bb197
bb197:
  %t908 = load i32, ptr %t9
  %t909 = load i32, ptr %t15
  %t910 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t911 = alloca i32, i32 1
  %t912 = getelementptr i32, ptr %t911, i32 0
  store i32 %t909, ptr %t912
  %t913 = alloca ptr, i32 1
  %t914 = getelementptr ptr, ptr %t913, i32 0
  store ptr %t912, ptr %t914
  %t915 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t908, ptr %t910, ptr %t913, ptr %t915, i32 1, i32 0)
  br label %bb198
bb198:
  br label %L411
L20400:
  %t916 = load i32, ptr %t11
  %t917 = add i32 %t916, 1
  store i32 %t917, ptr %t11
  br label %bb200
bb200:
  %t918 = load i32, ptr %t9
  %t919 = load i32, ptr %t15
  %t920 = load i32, ptr %t16
  %t921 = load i32, ptr %t17
  %t922 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t923 = alloca i32, i32 3
  %t924 = getelementptr i32, ptr %t923, i32 0
  store i32 %t919, ptr %t924
  %t925 = getelementptr i32, ptr %t923, i32 1
  store i32 %t920, ptr %t925
  %t926 = getelementptr i32, ptr %t923, i32 2
  store i32 %t921, ptr %t926
  %t927 = alloca ptr, i32 3
  %t928 = getelementptr ptr, ptr %t927, i32 0
  store ptr %t924, ptr %t928
  %t929 = getelementptr ptr, ptr %t927, i32 1
  store ptr %t925, ptr %t929
  %t930 = getelementptr ptr, ptr %t927, i32 2
  store ptr %t926, ptr %t930
  %t931 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t918, ptr %t922, ptr %t927, ptr %t931, i32 3, i32 0)
  br label %L411
L411:
  br label %bb202
bb202:
  store i32 41, ptr %t15
  %t932 = load i32, ptr %t13
  %t933 = icmp slt i32 %t932, 0
  br i1 %t933, label %L30410, label %arith_if_zero165
arith_if_zero165:
  %t934 = icmp eq i32 %t932, 0
  br i1 %t934, label %L410, label %L30410
L410:
  br label %bb205
bb205:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t935 = sext i32 3 to i64
  %t936 = sub i64 %t935, 1
  %t937 = mul i64 %t936, 1
  %t938 = add i64 0, %t937
  %t939 = getelementptr i8, ptr %t0, i64 %t938
  %t940 = alloca i8
  %t941 = getelementptr i8, ptr %t940, i32 0
  store i8 45, ptr %t941
  %t942 = alloca i32
  store i32 0, ptr %t942
  br label %str_loop_cond166
str_loop_cond166:
  %t943 = load i32, ptr %t942
  %t944 = icmp slt i32 %t943, 1
  br i1 %t944, label %str_loop_body167, label %str_loop_end171
str_loop_body167:
  %t945 = icmp slt i32 %t943, 1
  br i1 %t945, label %str_copy168, label %str_pad169
str_copy168:
  %t946 = getelementptr i8, ptr %t940, i32 %t943
  %t947 = load i8, ptr %t946
  %t948 = getelementptr i8, ptr %t939, i32 %t943
  store i8 %t947, ptr %t948
  br label %str_loop_inc170
str_pad169:
  %t949 = getelementptr i8, ptr %t939, i32 %t943
  store i8 32, ptr %t949
  br label %str_loop_inc170
str_loop_inc170:
  %t950 = add i32 %t943, 1
  store i32 %t950, ptr %t942
  br label %str_loop_cond166
str_loop_end171:
  %t951 = sext i32 3 to i64
  %t952 = sub i64 %t951, 1
  %t953 = mul i64 %t952, 1
  %t954 = add i64 0, %t953
  %t955 = getelementptr i8, ptr %t0, i64 %t954
  %t956 = alloca i32
  store i32 0, ptr %t956
  br label %str_loop_cond172
str_loop_cond172:
  %t957 = load i32, ptr %t956
  %t958 = icmp slt i32 %t957, 1
  br i1 %t958, label %str_loop_body173, label %str_loop_end177
str_loop_body173:
  %t959 = icmp slt i32 %t957, 1
  br i1 %t959, label %str_copy174, label %str_pad175
str_copy174:
  %t960 = getelementptr i8, ptr %t955, i32 %t957
  %t961 = load i8, ptr %t960
  %t962 = getelementptr i8, ptr %t3, i32 %t957
  store i8 %t961, ptr %t962
  br label %str_loop_inc176
str_pad175:
  %t963 = getelementptr i8, ptr %t3, i32 %t957
  store i8 32, ptr %t963
  br label %str_loop_inc176
str_loop_inc176:
  %t964 = add i32 %t957, 1
  store i32 %t964, ptr %t956
  br label %str_loop_cond172
str_loop_end177:
  %t965 = alloca i8
  %t966 = getelementptr i8, ptr %t965, i32 0
  store i8 45, ptr %t966
  %t967 = call i32 @col6forge_char_compare(ptr %t3, i32 1, ptr %t965, i32 1)
  %t968 = icmp eq i32 %t967, 0
  br i1 %t968, label %if_then178, label %L40410
if_then178:
  store i32 1, ptr %t16
  br label %L40410
L40410:
  %t969 = load i32, ptr %t16
  %t970 = sub i32 %t969, 1
  %t971 = icmp slt i32 %t970, 0
  br i1 %t971, label %L20410, label %arith_if_zero179
arith_if_zero179:
  %t972 = icmp eq i32 %t970, 0
  br i1 %t972, label %L10410, label %L20410
L30410:
  %t973 = load i32, ptr %t12
  %t974 = add i32 %t973, 1
  store i32 %t974, ptr %t12
  br label %bb212
bb212:
  %t975 = load i32, ptr %t9
  %t976 = load i32, ptr %t15
  %t977 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t978 = alloca i32, i32 1
  %t979 = getelementptr i32, ptr %t978, i32 0
  store i32 %t976, ptr %t979
  %t980 = alloca ptr, i32 1
  %t981 = getelementptr ptr, ptr %t980, i32 0
  store ptr %t979, ptr %t981
  %t982 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t975, ptr %t977, ptr %t980, ptr %t982, i32 1, i32 0)
  br label %bb213
bb213:
  %t983 = load i32, ptr %t13
  %t984 = icmp slt i32 %t983, 0
  br i1 %t984, label %L10410, label %arith_if_zero180
arith_if_zero180:
  %t985 = icmp eq i32 %t983, 0
  br i1 %t985, label %L421, label %L20410
L10410:
  %t986 = load i32, ptr %t10
  %t987 = add i32 %t986, 1
  store i32 %t987, ptr %t10
  br label %bb215
bb215:
  %t988 = load i32, ptr %t9
  %t989 = load i32, ptr %t15
  %t990 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t991 = alloca i32, i32 1
  %t992 = getelementptr i32, ptr %t991, i32 0
  store i32 %t989, ptr %t992
  %t993 = alloca ptr, i32 1
  %t994 = getelementptr ptr, ptr %t993, i32 0
  store ptr %t992, ptr %t994
  %t995 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t988, ptr %t990, ptr %t993, ptr %t995, i32 1, i32 0)
  br label %bb216
bb216:
  br label %L421
L20410:
  %t996 = load i32, ptr %t11
  %t997 = add i32 %t996, 1
  store i32 %t997, ptr %t11
  br label %bb218
bb218:
  %t998 = load i32, ptr %t9
  %t999 = load i32, ptr %t15
  %t1000 = load i32, ptr %t16
  %t1001 = load i32, ptr %t17
  %t1002 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1003 = alloca i32, i32 3
  %t1004 = getelementptr i32, ptr %t1003, i32 0
  store i32 %t999, ptr %t1004
  %t1005 = getelementptr i32, ptr %t1003, i32 1
  store i32 %t1000, ptr %t1005
  %t1006 = getelementptr i32, ptr %t1003, i32 2
  store i32 %t1001, ptr %t1006
  %t1007 = alloca ptr, i32 3
  %t1008 = getelementptr ptr, ptr %t1007, i32 0
  store ptr %t1004, ptr %t1008
  %t1009 = getelementptr ptr, ptr %t1007, i32 1
  store ptr %t1005, ptr %t1009
  %t1010 = getelementptr ptr, ptr %t1007, i32 2
  store ptr %t1006, ptr %t1010
  %t1011 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t998, ptr %t1002, ptr %t1007, ptr %t1011, i32 3, i32 0)
  br label %L421
L421:
  br label %bb220
bb220:
  %t1012 = sext i32 4 to i64
  %t1013 = sub i64 %t1012, 1
  %t1014 = mul i64 %t1013, 1
  %t1015 = add i64 0, %t1014
  %t1016 = getelementptr i8, ptr %t0, i64 %t1015
  %t1017 = alloca i8
  %t1018 = getelementptr i8, ptr %t1017, i32 0
  store i8 65, ptr %t1018
  %t1019 = alloca i32
  store i32 0, ptr %t1019
  br label %str_loop_cond181
str_loop_cond181:
  %t1020 = load i32, ptr %t1019
  %t1021 = icmp slt i32 %t1020, 1
  br i1 %t1021, label %str_loop_body182, label %str_loop_end186
str_loop_body182:
  %t1022 = icmp slt i32 %t1020, 1
  br i1 %t1022, label %str_copy183, label %str_pad184
str_copy183:
  %t1023 = getelementptr i8, ptr %t1017, i32 %t1020
  %t1024 = load i8, ptr %t1023
  %t1025 = getelementptr i8, ptr %t1016, i32 %t1020
  store i8 %t1024, ptr %t1025
  br label %str_loop_inc185
str_pad184:
  %t1026 = getelementptr i8, ptr %t1016, i32 %t1020
  store i8 32, ptr %t1026
  br label %str_loop_inc185
str_loop_inc185:
  %t1027 = add i32 %t1020, 1
  store i32 %t1027, ptr %t1019
  br label %str_loop_cond181
str_loop_end186:
  %t1028 = sext i32 3 to i64
  %t1029 = sub i64 %t1028, 1
  %t1030 = mul i64 %t1029, 1
  %t1031 = add i64 0, %t1030
  %t1032 = getelementptr i8, ptr %t2, i64 %t1031
  %t1033 = alloca i8
  %t1034 = getelementptr i8, ptr %t1033, i32 0
  store i8 49, ptr %t1034
  %t1035 = alloca i32
  store i32 0, ptr %t1035
  br label %str_loop_cond187
str_loop_cond187:
  %t1036 = load i32, ptr %t1035
  %t1037 = icmp slt i32 %t1036, 1
  br i1 %t1037, label %str_loop_body188, label %str_loop_end192
str_loop_body188:
  %t1038 = icmp slt i32 %t1036, 1
  br i1 %t1038, label %str_copy189, label %str_pad190
str_copy189:
  %t1039 = getelementptr i8, ptr %t1033, i32 %t1036
  %t1040 = load i8, ptr %t1039
  %t1041 = getelementptr i8, ptr %t1032, i32 %t1036
  store i8 %t1040, ptr %t1041
  br label %str_loop_inc191
str_pad190:
  %t1042 = getelementptr i8, ptr %t1032, i32 %t1036
  store i8 32, ptr %t1042
  br label %str_loop_inc191
str_loop_inc191:
  %t1043 = add i32 %t1036, 1
  store i32 %t1043, ptr %t1035
  br label %str_loop_cond187
str_loop_end192:
  %t1044 = alloca i8
  %t1045 = getelementptr i8, ptr %t1044, i32 0
  store i8 65, ptr %t1045
  %t1046 = alloca i32
  store i32 0, ptr %t1046
  br label %str_loop_cond193
str_loop_cond193:
  %t1047 = load i32, ptr %t1046
  %t1048 = icmp slt i32 %t1047, 1
  br i1 %t1048, label %str_loop_body194, label %str_loop_end198
str_loop_body194:
  %t1049 = icmp slt i32 %t1047, 1
  br i1 %t1049, label %str_copy195, label %str_pad196
str_copy195:
  %t1050 = getelementptr i8, ptr %t1044, i32 %t1047
  %t1051 = load i8, ptr %t1050
  %t1052 = getelementptr i8, ptr %t1, i32 %t1047
  store i8 %t1051, ptr %t1052
  br label %str_loop_inc197
str_pad196:
  %t1053 = getelementptr i8, ptr %t1, i32 %t1047
  store i8 32, ptr %t1053
  br label %str_loop_inc197
str_loop_inc197:
  %t1054 = add i32 %t1047, 1
  store i32 %t1054, ptr %t1046
  br label %str_loop_cond193
str_loop_end198:
  %t1055 = alloca i8
  %t1056 = getelementptr i8, ptr %t1055, i32 0
  store i8 49, ptr %t1056
  %t1057 = alloca i32
  store i32 0, ptr %t1057
  br label %str_loop_cond199
str_loop_cond199:
  %t1058 = load i32, ptr %t1057
  %t1059 = icmp slt i32 %t1058, 1
  br i1 %t1059, label %str_loop_body200, label %str_loop_end204
str_loop_body200:
  %t1060 = icmp slt i32 %t1058, 1
  br i1 %t1060, label %str_copy201, label %str_pad202
str_copy201:
  %t1061 = getelementptr i8, ptr %t1055, i32 %t1058
  %t1062 = load i8, ptr %t1061
  %t1063 = getelementptr i8, ptr %t3, i32 %t1058
  store i8 %t1062, ptr %t1063
  br label %str_loop_inc203
str_pad202:
  %t1064 = getelementptr i8, ptr %t3, i32 %t1058
  store i8 32, ptr %t1064
  br label %str_loop_inc203
str_loop_inc203:
  %t1065 = add i32 %t1058, 1
  store i32 %t1065, ptr %t1057
  br label %str_loop_cond199
str_loop_end204:
  store i32 42, ptr %t15
  %t1066 = load i32, ptr %t13
  %t1067 = icmp slt i32 %t1066, 0
  br i1 %t1067, label %L30420, label %arith_if_zero205
arith_if_zero205:
  %t1068 = icmp eq i32 %t1066, 0
  br i1 %t1068, label %L420, label %L30420
L420:
  br label %bb227
bb227:
  store i32 1, ptr %t16
  store i32 3, ptr %t17
  %t1069 = sext i32 4 to i64
  %t1070 = sub i64 %t1069, 1
  %t1071 = mul i64 %t1070, 1
  %t1072 = add i64 0, %t1071
  %t1073 = getelementptr i8, ptr %t0, i64 %t1072
  %t1074 = alloca i8
  %t1075 = getelementptr i8, ptr %t1074, i32 0
  store i8 49, ptr %t1075
  %t1076 = call i32 @col6forge_char_compare(ptr %t1073, i32 1, ptr %t1074, i32 1)
  %t1077 = icmp eq i32 %t1076, 0
  br i1 %t1077, label %if_then206, label %bb230
if_then206:
  %t1078 = load i32, ptr %t16
  %t1079 = mul i32 %t1078, 2
  store i32 %t1079, ptr %t16
  br label %bb230
bb230:
  %t1080 = alloca i8
  %t1081 = getelementptr i8, ptr %t1080, i32 0
  store i8 65, ptr %t1081
  %t1082 = sext i32 3 to i64
  %t1083 = sub i64 %t1082, 1
  %t1084 = mul i64 %t1083, 1
  %t1085 = add i64 0, %t1084
  %t1086 = getelementptr i8, ptr %t2, i64 %t1085
  %t1087 = call i32 @col6forge_char_compare(ptr %t1080, i32 1, ptr %t1086, i32 1)
  %t1088 = icmp ne i32 %t1087, 0
  br i1 %t1088, label %if_then207, label %L40420
if_then207:
  %t1089 = load i32, ptr %t16
  %t1090 = mul i32 %t1089, 3
  store i32 %t1090, ptr %t16
  br label %L40420
L40420:
  %t1091 = load i32, ptr %t16
  %t1092 = sub i32 %t1091, 3
  %t1093 = icmp slt i32 %t1092, 0
  br i1 %t1093, label %L20420, label %arith_if_zero208
arith_if_zero208:
  %t1094 = icmp eq i32 %t1092, 0
  br i1 %t1094, label %L10420, label %L20420
L30420:
  %t1095 = load i32, ptr %t12
  %t1096 = add i32 %t1095, 1
  store i32 %t1096, ptr %t12
  br label %bb233
bb233:
  %t1097 = load i32, ptr %t9
  %t1098 = load i32, ptr %t15
  %t1099 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1100 = alloca i32, i32 1
  %t1101 = getelementptr i32, ptr %t1100, i32 0
  store i32 %t1098, ptr %t1101
  %t1102 = alloca ptr, i32 1
  %t1103 = getelementptr ptr, ptr %t1102, i32 0
  store ptr %t1101, ptr %t1103
  %t1104 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1097, ptr %t1099, ptr %t1102, ptr %t1104, i32 1, i32 0)
  br label %bb234
bb234:
  %t1105 = load i32, ptr %t13
  %t1106 = icmp slt i32 %t1105, 0
  br i1 %t1106, label %L10420, label %arith_if_zero209
arith_if_zero209:
  %t1107 = icmp eq i32 %t1105, 0
  br i1 %t1107, label %L431, label %L20420
L10420:
  %t1108 = load i32, ptr %t10
  %t1109 = add i32 %t1108, 1
  store i32 %t1109, ptr %t10
  br label %bb236
bb236:
  %t1110 = load i32, ptr %t9
  %t1111 = load i32, ptr %t15
  %t1112 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1113 = alloca i32, i32 1
  %t1114 = getelementptr i32, ptr %t1113, i32 0
  store i32 %t1111, ptr %t1114
  %t1115 = alloca ptr, i32 1
  %t1116 = getelementptr ptr, ptr %t1115, i32 0
  store ptr %t1114, ptr %t1116
  %t1117 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1110, ptr %t1112, ptr %t1115, ptr %t1117, i32 1, i32 0)
  br label %bb237
bb237:
  br label %L431
L20420:
  %t1118 = load i32, ptr %t11
  %t1119 = add i32 %t1118, 1
  store i32 %t1119, ptr %t11
  br label %bb239
bb239:
  %t1120 = load i32, ptr %t9
  %t1121 = load i32, ptr %t15
  %t1122 = load i32, ptr %t16
  %t1123 = load i32, ptr %t17
  %t1124 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1125 = alloca i32, i32 3
  %t1126 = getelementptr i32, ptr %t1125, i32 0
  store i32 %t1121, ptr %t1126
  %t1127 = getelementptr i32, ptr %t1125, i32 1
  store i32 %t1122, ptr %t1127
  %t1128 = getelementptr i32, ptr %t1125, i32 2
  store i32 %t1123, ptr %t1128
  %t1129 = alloca ptr, i32 3
  %t1130 = getelementptr ptr, ptr %t1129, i32 0
  store ptr %t1126, ptr %t1130
  %t1131 = getelementptr ptr, ptr %t1129, i32 1
  store ptr %t1127, ptr %t1131
  %t1132 = getelementptr ptr, ptr %t1129, i32 2
  store ptr %t1128, ptr %t1132
  %t1133 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1120, ptr %t1124, ptr %t1129, ptr %t1133, i32 3, i32 0)
  br label %L431
L431:
  br label %bb241
bb241:
  store i32 43, ptr %t15
  %t1134 = load i32, ptr %t13
  %t1135 = icmp slt i32 %t1134, 0
  br i1 %t1135, label %L30430, label %arith_if_zero210
arith_if_zero210:
  %t1136 = icmp eq i32 %t1134, 0
  br i1 %t1136, label %L430, label %L30430
L430:
  br label %bb244
bb244:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1137 = sext i32 4 to i64
  %t1138 = sub i64 %t1137, 1
  %t1139 = mul i64 %t1138, 1
  %t1140 = add i64 0, %t1139
  %t1141 = getelementptr i8, ptr %t0, i64 %t1140
  %t1142 = call i32 @col6forge_char_compare(ptr %t1141, i32 1, ptr %t3, i32 1)
  %t1143 = icmp sle i32 %t1142, 0
  br i1 %t1143, label %if_then211, label %bb247
if_then211:
  %t1144 = load i32, ptr %t16
  %t1145 = add i32 %t1144, 1
  store i32 %t1145, ptr %t16
  br label %bb247
bb247:
  %t1146 = sext i32 3 to i64
  %t1147 = sub i64 %t1146, 1
  %t1148 = mul i64 %t1147, 1
  %t1149 = add i64 0, %t1148
  %t1150 = getelementptr i8, ptr %t2, i64 %t1149
  %t1151 = call i32 @col6forge_char_compare(ptr %t1, i32 1, ptr %t1150, i32 1)
  %t1152 = icmp sge i32 %t1151, 0
  br i1 %t1152, label %if_then212, label %L40430
if_then212:
  %t1153 = load i32, ptr %t16
  %t1154 = add i32 %t1153, 1
  store i32 %t1154, ptr %t16
  br label %L40430
L40430:
  %t1155 = load i32, ptr %t16
  %t1156 = sub i32 %t1155, 1
  %t1157 = icmp slt i32 %t1156, 0
  br i1 %t1157, label %L20430, label %arith_if_zero213
arith_if_zero213:
  %t1158 = icmp eq i32 %t1156, 0
  br i1 %t1158, label %L10430, label %L20430
L30430:
  %t1159 = load i32, ptr %t12
  %t1160 = add i32 %t1159, 1
  store i32 %t1160, ptr %t12
  br label %bb250
bb250:
  %t1161 = load i32, ptr %t9
  %t1162 = load i32, ptr %t15
  %t1163 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1164 = alloca i32, i32 1
  %t1165 = getelementptr i32, ptr %t1164, i32 0
  store i32 %t1162, ptr %t1165
  %t1166 = alloca ptr, i32 1
  %t1167 = getelementptr ptr, ptr %t1166, i32 0
  store ptr %t1165, ptr %t1167
  %t1168 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1161, ptr %t1163, ptr %t1166, ptr %t1168, i32 1, i32 0)
  br label %bb251
bb251:
  %t1169 = load i32, ptr %t13
  %t1170 = icmp slt i32 %t1169, 0
  br i1 %t1170, label %L10430, label %arith_if_zero214
arith_if_zero214:
  %t1171 = icmp eq i32 %t1169, 0
  br i1 %t1171, label %L441, label %L20430
L10430:
  %t1172 = load i32, ptr %t10
  %t1173 = add i32 %t1172, 1
  store i32 %t1173, ptr %t10
  br label %bb253
bb253:
  %t1174 = load i32, ptr %t9
  %t1175 = load i32, ptr %t15
  %t1176 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1177 = alloca i32, i32 1
  %t1178 = getelementptr i32, ptr %t1177, i32 0
  store i32 %t1175, ptr %t1178
  %t1179 = alloca ptr, i32 1
  %t1180 = getelementptr ptr, ptr %t1179, i32 0
  store ptr %t1178, ptr %t1180
  %t1181 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1174, ptr %t1176, ptr %t1179, ptr %t1181, i32 1, i32 0)
  br label %bb254
bb254:
  br label %L441
L20430:
  %t1182 = load i32, ptr %t11
  %t1183 = add i32 %t1182, 1
  store i32 %t1183, ptr %t11
  br label %bb256
bb256:
  %t1184 = load i32, ptr %t9
  %t1185 = load i32, ptr %t15
  %t1186 = load i32, ptr %t16
  %t1187 = load i32, ptr %t17
  %t1188 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1189 = alloca i32, i32 3
  %t1190 = getelementptr i32, ptr %t1189, i32 0
  store i32 %t1185, ptr %t1190
  %t1191 = getelementptr i32, ptr %t1189, i32 1
  store i32 %t1186, ptr %t1191
  %t1192 = getelementptr i32, ptr %t1189, i32 2
  store i32 %t1187, ptr %t1192
  %t1193 = alloca ptr, i32 3
  %t1194 = getelementptr ptr, ptr %t1193, i32 0
  store ptr %t1190, ptr %t1194
  %t1195 = getelementptr ptr, ptr %t1193, i32 1
  store ptr %t1191, ptr %t1195
  %t1196 = getelementptr ptr, ptr %t1193, i32 2
  store ptr %t1192, ptr %t1196
  %t1197 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1184, ptr %t1188, ptr %t1193, ptr %t1197, i32 3, i32 0)
  br label %L441
L441:
  br label %bb258
bb258:
  store i32 44, ptr %t15
  %t1198 = load i32, ptr %t13
  %t1199 = icmp slt i32 %t1198, 0
  br i1 %t1199, label %L30440, label %arith_if_zero215
arith_if_zero215:
  %t1200 = icmp eq i32 %t1198, 0
  br i1 %t1200, label %L440, label %L30440
L440:
  br label %bb261
bb261:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1201 = sext i32 4 to i64
  %t1202 = sub i64 %t1201, 1
  %t1203 = mul i64 %t1202, 1
  %t1204 = add i64 0, %t1203
  %t1205 = getelementptr i8, ptr %t0, i64 %t1204
  %t1206 = sext i32 3 to i64
  %t1207 = sub i64 %t1206, 1
  %t1208 = mul i64 %t1207, 1
  %t1209 = add i64 0, %t1208
  %t1210 = getelementptr i8, ptr %t2, i64 %t1209
  %t1211 = call i32 @col6forge_char_compare(ptr %t1205, i32 1, ptr %t1210, i32 1)
  %t1212 = icmp slt i32 %t1211, 0
  br i1 %t1212, label %if_then216, label %bb264
if_then216:
  %t1213 = load i32, ptr %t16
  %t1214 = add i32 %t1213, 1
  store i32 %t1214, ptr %t16
  br label %bb264
bb264:
  %t1215 = sext i32 4 to i64
  %t1216 = sub i64 %t1215, 1
  %t1217 = mul i64 %t1216, 1
  %t1218 = add i64 0, %t1217
  %t1219 = getelementptr i8, ptr %t0, i64 %t1218
  %t1220 = sext i32 3 to i64
  %t1221 = sub i64 %t1220, 1
  %t1222 = mul i64 %t1221, 1
  %t1223 = add i64 0, %t1222
  %t1224 = getelementptr i8, ptr %t2, i64 %t1223
  %t1225 = call i32 @col6forge_char_compare(ptr %t1219, i32 1, ptr %t1224, i32 1)
  %t1226 = icmp sgt i32 %t1225, 0
  br i1 %t1226, label %if_then217, label %L40440
if_then217:
  %t1227 = load i32, ptr %t16
  %t1228 = add i32 %t1227, 1
  store i32 %t1228, ptr %t16
  br label %L40440
L40440:
  %t1229 = load i32, ptr %t16
  %t1230 = sub i32 %t1229, 1
  %t1231 = icmp slt i32 %t1230, 0
  br i1 %t1231, label %L20440, label %arith_if_zero218
arith_if_zero218:
  %t1232 = icmp eq i32 %t1230, 0
  br i1 %t1232, label %L10440, label %L20440
L30440:
  %t1233 = load i32, ptr %t12
  %t1234 = add i32 %t1233, 1
  store i32 %t1234, ptr %t12
  br label %bb267
bb267:
  %t1235 = load i32, ptr %t9
  %t1236 = load i32, ptr %t15
  %t1237 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1238 = alloca i32, i32 1
  %t1239 = getelementptr i32, ptr %t1238, i32 0
  store i32 %t1236, ptr %t1239
  %t1240 = alloca ptr, i32 1
  %t1241 = getelementptr ptr, ptr %t1240, i32 0
  store ptr %t1239, ptr %t1241
  %t1242 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1235, ptr %t1237, ptr %t1240, ptr %t1242, i32 1, i32 0)
  br label %bb268
bb268:
  %t1243 = load i32, ptr %t13
  %t1244 = icmp slt i32 %t1243, 0
  br i1 %t1244, label %L10440, label %arith_if_zero219
arith_if_zero219:
  %t1245 = icmp eq i32 %t1243, 0
  br i1 %t1245, label %L451, label %L20440
L10440:
  %t1246 = load i32, ptr %t10
  %t1247 = add i32 %t1246, 1
  store i32 %t1247, ptr %t10
  br label %bb270
bb270:
  %t1248 = load i32, ptr %t9
  %t1249 = load i32, ptr %t15
  %t1250 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1251 = alloca i32, i32 1
  %t1252 = getelementptr i32, ptr %t1251, i32 0
  store i32 %t1249, ptr %t1252
  %t1253 = alloca ptr, i32 1
  %t1254 = getelementptr ptr, ptr %t1253, i32 0
  store ptr %t1252, ptr %t1254
  %t1255 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1248, ptr %t1250, ptr %t1253, ptr %t1255, i32 1, i32 0)
  br label %bb271
bb271:
  br label %L451
L20440:
  %t1256 = load i32, ptr %t11
  %t1257 = add i32 %t1256, 1
  store i32 %t1257, ptr %t11
  br label %bb273
bb273:
  %t1258 = load i32, ptr %t9
  %t1259 = load i32, ptr %t15
  %t1260 = load i32, ptr %t16
  %t1261 = load i32, ptr %t17
  %t1262 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1263 = alloca i32, i32 3
  %t1264 = getelementptr i32, ptr %t1263, i32 0
  store i32 %t1259, ptr %t1264
  %t1265 = getelementptr i32, ptr %t1263, i32 1
  store i32 %t1260, ptr %t1265
  %t1266 = getelementptr i32, ptr %t1263, i32 2
  store i32 %t1261, ptr %t1266
  %t1267 = alloca ptr, i32 3
  %t1268 = getelementptr ptr, ptr %t1267, i32 0
  store ptr %t1264, ptr %t1268
  %t1269 = getelementptr ptr, ptr %t1267, i32 1
  store ptr %t1265, ptr %t1269
  %t1270 = getelementptr ptr, ptr %t1267, i32 2
  store ptr %t1266, ptr %t1270
  %t1271 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1258, ptr %t1262, ptr %t1267, ptr %t1271, i32 3, i32 0)
  br label %L451
L451:
  br label %bb275
bb275:
  store i32 45, ptr %t15
  %t1272 = load i32, ptr %t13
  %t1273 = icmp slt i32 %t1272, 0
  br i1 %t1273, label %L30450, label %arith_if_zero220
arith_if_zero220:
  %t1274 = icmp eq i32 %t1272, 0
  br i1 %t1274, label %L450, label %L30450
L450:
  br label %bb278
bb278:
  store i32 1, ptr %t16
  store i32 30, ptr %t17
  %t1275 = sext i32 5 to i64
  %t1276 = sub i64 %t1275, 1
  %t1277 = mul i64 %t1276, 1
  %t1278 = add i64 0, %t1277
  %t1279 = getelementptr i8, ptr %t0, i64 %t1278
  %t1280 = alloca i8
  %t1281 = getelementptr i8, ptr %t1280, i32 0
  store i8 32, ptr %t1281
  %t1282 = call i32 @col6forge_char_compare(ptr %t1279, i32 1, ptr %t1280, i32 1)
  %t1283 = icmp eq i32 %t1282, 0
  br i1 %t1283, label %if_then221, label %bb281
if_then221:
  %t1284 = load i32, ptr %t16
  %t1285 = mul i32 %t1284, 2
  store i32 %t1285, ptr %t16
  br label %bb281
bb281:
  %t1286 = sext i32 5 to i64
  %t1287 = sub i64 %t1286, 1
  %t1288 = mul i64 %t1287, 1
  %t1289 = add i64 0, %t1288
  %t1290 = getelementptr i8, ptr %t2, i64 %t1289
  %t1291 = alloca i8
  %t1292 = getelementptr i8, ptr %t1291, i32 0
  store i8 32, ptr %t1292
  %t1293 = call i32 @col6forge_char_compare(ptr %t1290, i32 1, ptr %t1291, i32 1)
  %t1294 = icmp eq i32 %t1293, 0
  br i1 %t1294, label %if_then222, label %bb282
if_then222:
  %t1295 = load i32, ptr %t16
  %t1296 = mul i32 %t1295, 3
  store i32 %t1296, ptr %t16
  br label %bb282
bb282:
  %t1297 = sext i32 5 to i64
  %t1298 = sub i64 %t1297, 1
  %t1299 = mul i64 %t1298, 1
  %t1300 = add i64 0, %t1299
  %t1301 = getelementptr i8, ptr %t0, i64 %t1300
  %t1302 = sext i32 5 to i64
  %t1303 = sub i64 %t1302, 1
  %t1304 = mul i64 %t1303, 1
  %t1305 = add i64 0, %t1304
  %t1306 = getelementptr i8, ptr %t2, i64 %t1305
  %t1307 = call i32 @col6forge_char_compare(ptr %t1301, i32 1, ptr %t1306, i32 1)
  %t1308 = icmp eq i32 %t1307, 0
  br i1 %t1308, label %if_then223, label %L40450
if_then223:
  %t1309 = load i32, ptr %t16
  %t1310 = mul i32 %t1309, 5
  store i32 %t1310, ptr %t16
  br label %L40450
L40450:
  %t1311 = load i32, ptr %t16
  %t1312 = sub i32 %t1311, 30
  %t1313 = icmp slt i32 %t1312, 0
  br i1 %t1313, label %L20450, label %arith_if_zero224
arith_if_zero224:
  %t1314 = icmp eq i32 %t1312, 0
  br i1 %t1314, label %L10450, label %L20450
L30450:
  %t1315 = load i32, ptr %t12
  %t1316 = add i32 %t1315, 1
  store i32 %t1316, ptr %t12
  br label %bb285
bb285:
  %t1317 = load i32, ptr %t9
  %t1318 = load i32, ptr %t15
  %t1319 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1320 = alloca i32, i32 1
  %t1321 = getelementptr i32, ptr %t1320, i32 0
  store i32 %t1318, ptr %t1321
  %t1322 = alloca ptr, i32 1
  %t1323 = getelementptr ptr, ptr %t1322, i32 0
  store ptr %t1321, ptr %t1323
  %t1324 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1317, ptr %t1319, ptr %t1322, ptr %t1324, i32 1, i32 0)
  br label %bb286
bb286:
  %t1325 = load i32, ptr %t13
  %t1326 = icmp slt i32 %t1325, 0
  br i1 %t1326, label %L10450, label %arith_if_zero225
arith_if_zero225:
  %t1327 = icmp eq i32 %t1325, 0
  br i1 %t1327, label %L461, label %L20450
L10450:
  %t1328 = load i32, ptr %t10
  %t1329 = add i32 %t1328, 1
  store i32 %t1329, ptr %t10
  br label %bb288
bb288:
  %t1330 = load i32, ptr %t9
  %t1331 = load i32, ptr %t15
  %t1332 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1333 = alloca i32, i32 1
  %t1334 = getelementptr i32, ptr %t1333, i32 0
  store i32 %t1331, ptr %t1334
  %t1335 = alloca ptr, i32 1
  %t1336 = getelementptr ptr, ptr %t1335, i32 0
  store ptr %t1334, ptr %t1336
  %t1337 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1330, ptr %t1332, ptr %t1335, ptr %t1337, i32 1, i32 0)
  br label %bb289
bb289:
  br label %L461
L20450:
  %t1338 = load i32, ptr %t11
  %t1339 = add i32 %t1338, 1
  store i32 %t1339, ptr %t11
  br label %bb291
bb291:
  %t1340 = load i32, ptr %t9
  %t1341 = load i32, ptr %t15
  %t1342 = load i32, ptr %t16
  %t1343 = load i32, ptr %t17
  %t1344 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1345 = alloca i32, i32 3
  %t1346 = getelementptr i32, ptr %t1345, i32 0
  store i32 %t1341, ptr %t1346
  %t1347 = getelementptr i32, ptr %t1345, i32 1
  store i32 %t1342, ptr %t1347
  %t1348 = getelementptr i32, ptr %t1345, i32 2
  store i32 %t1343, ptr %t1348
  %t1349 = alloca ptr, i32 3
  %t1350 = getelementptr ptr, ptr %t1349, i32 0
  store ptr %t1346, ptr %t1350
  %t1351 = getelementptr ptr, ptr %t1349, i32 1
  store ptr %t1347, ptr %t1351
  %t1352 = getelementptr ptr, ptr %t1349, i32 2
  store ptr %t1348, ptr %t1352
  %t1353 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1340, ptr %t1344, ptr %t1349, ptr %t1353, i32 3, i32 0)
  br label %L461
L461:
  br label %bb293
bb293:
  br label %do_prelude226
do_prelude226:
  store i32 1, ptr %t14
  %t1354 = icmp sle i32 1, 5
  %t1355 = icmp ne i32 1, 0
  br i1 %t1355, label %do_trip_range229, label %do_trip_zero_step230
do_trip_zero_step230:
  %t1356 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1356, i32 547, i32 7)
  %t1357 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1357)
  call void @llvm.trap()
  unreachable
do_trip_range229:
  br i1 %t1354, label %do_trip_calc227, label %do_trip_empty228
do_trip_calc227:
  %t1358 = sub i32 5, 1
  %t1359 = add i32 %t1358, 1
  %t1360 = sdiv i32 %t1359, 1
  %t1361 = sext i32 %t1360 to i64
  br label %do_trip_done231
do_trip_empty228:
  br label %do_trip_done231
do_trip_done231:
  %t1362 = phi i64 [ %t1361, %do_trip_calc227 ], [ 0, %do_trip_empty228 ]
  br label %do_test232
do_test232:
  %t1363 = phi i64 [ 0, %do_trip_done231 ], [ %t1364, %do_inc233 ]
  %t1365 = icmp slt i64 %t1363, %t1362
  br i1 %t1365, label %bb294, label %bb297
bb294:
  %t1366 = load i32, ptr %t14
  %t1367 = sext i32 %t1366 to i64
  %t1368 = sub i64 %t1367, 1
  %t1369 = mul i64 %t1368, 1
  %t1370 = add i64 0, %t1369
  %t1371 = mul i64 %t1370, 2
  %t1372 = getelementptr i8, ptr %t4, i64 %t1371
  %t1373 = alloca i8, i32 2
  %t1374 = getelementptr i8, ptr %t1373, i32 0
  store i8 32, ptr %t1374
  %t1375 = getelementptr i8, ptr %t1373, i32 1
  store i8 32, ptr %t1375
  %t1376 = alloca i32
  store i32 0, ptr %t1376
  br label %str_loop_cond234
str_loop_cond234:
  %t1377 = load i32, ptr %t1376
  %t1378 = icmp slt i32 %t1377, 2
  br i1 %t1378, label %str_loop_body235, label %str_loop_end239
str_loop_body235:
  %t1379 = icmp slt i32 %t1377, 2
  br i1 %t1379, label %str_copy236, label %str_pad237
str_copy236:
  %t1380 = getelementptr i8, ptr %t1373, i32 %t1377
  %t1381 = load i8, ptr %t1380
  %t1382 = getelementptr i8, ptr %t1372, i32 %t1377
  store i8 %t1381, ptr %t1382
  br label %str_loop_inc238
str_pad237:
  %t1383 = getelementptr i8, ptr %t1372, i32 %t1377
  store i8 32, ptr %t1383
  br label %str_loop_inc238
str_loop_inc238:
  %t1384 = add i32 %t1377, 1
  store i32 %t1384, ptr %t1376
  br label %str_loop_cond234
str_loop_end239:
  %t1385 = load i32, ptr %t14
  %t1386 = sext i32 %t1385 to i64
  %t1387 = sub i64 %t1386, 1
  %t1388 = mul i64 %t1387, 1
  %t1389 = add i64 0, %t1388
  %t1390 = mul i64 %t1389, 2
  %t1391 = getelementptr i8, ptr %t6, i64 %t1390
  %t1392 = alloca i8, i32 2
  %t1393 = getelementptr i8, ptr %t1392, i32 0
  store i8 32, ptr %t1393
  %t1394 = getelementptr i8, ptr %t1392, i32 1
  store i8 32, ptr %t1394
  %t1395 = alloca i32
  store i32 0, ptr %t1395
  br label %str_loop_cond240
str_loop_cond240:
  %t1396 = load i32, ptr %t1395
  %t1397 = icmp slt i32 %t1396, 2
  br i1 %t1397, label %str_loop_body241, label %str_loop_end245
str_loop_body241:
  %t1398 = icmp slt i32 %t1396, 2
  br i1 %t1398, label %str_copy242, label %str_pad243
str_copy242:
  %t1399 = getelementptr i8, ptr %t1392, i32 %t1396
  %t1400 = load i8, ptr %t1399
  %t1401 = getelementptr i8, ptr %t1391, i32 %t1396
  store i8 %t1400, ptr %t1401
  br label %str_loop_inc244
str_pad243:
  %t1402 = getelementptr i8, ptr %t1391, i32 %t1396
  store i8 32, ptr %t1402
  br label %str_loop_inc244
str_loop_inc244:
  %t1403 = add i32 %t1396, 1
  store i32 %t1403, ptr %t1395
  br label %str_loop_cond240
str_loop_end245:
  br label %L462
L462:
  br label %do_inc233
do_inc233:
  %t1404 = load i32, ptr %t14
  %t1405 = add i32 %t1404, 1
  store i32 %t1405, ptr %t14
  %t1364 = add i64 %t1363, 1
  br label %do_test232
bb297:
  store i32 46, ptr %t15
  %t1406 = load i32, ptr %t13
  %t1407 = icmp slt i32 %t1406, 0
  br i1 %t1407, label %L30460, label %arith_if_zero246
arith_if_zero246:
  %t1408 = icmp eq i32 %t1406, 0
  br i1 %t1408, label %L460, label %L30460
L460:
  br label %bb300
bb300:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1409 = sext i32 1 to i64
  %t1410 = sub i64 %t1409, 1
  %t1411 = mul i64 %t1410, 1
  %t1412 = add i64 0, %t1411
  %t1413 = mul i64 %t1412, 2
  %t1414 = getelementptr i8, ptr %t4, i64 %t1413
  %t1415 = alloca i8, i32 2
  %t1416 = getelementptr i8, ptr %t1415, i32 0
  store i8 65, ptr %t1416
  %t1417 = getelementptr i8, ptr %t1415, i32 1
  store i8 66, ptr %t1417
  %t1418 = alloca i32
  store i32 0, ptr %t1418
  br label %str_loop_cond247
str_loop_cond247:
  %t1419 = load i32, ptr %t1418
  %t1420 = icmp slt i32 %t1419, 2
  br i1 %t1420, label %str_loop_body248, label %str_loop_end252
str_loop_body248:
  %t1421 = icmp slt i32 %t1419, 2
  br i1 %t1421, label %str_copy249, label %str_pad250
str_copy249:
  %t1422 = getelementptr i8, ptr %t1415, i32 %t1419
  %t1423 = load i8, ptr %t1422
  %t1424 = getelementptr i8, ptr %t1414, i32 %t1419
  store i8 %t1423, ptr %t1424
  br label %str_loop_inc251
str_pad250:
  %t1425 = getelementptr i8, ptr %t1414, i32 %t1419
  store i8 32, ptr %t1425
  br label %str_loop_inc251
str_loop_inc251:
  %t1426 = add i32 %t1419, 1
  store i32 %t1426, ptr %t1418
  br label %str_loop_cond247
str_loop_end252:
  %t1427 = sext i32 1 to i64
  %t1428 = sub i64 %t1427, 1
  %t1429 = mul i64 %t1428, 1
  %t1430 = add i64 0, %t1429
  %t1431 = mul i64 %t1430, 2
  %t1432 = getelementptr i8, ptr %t4, i64 %t1431
  %t1433 = alloca i8, i32 2
  %t1434 = getelementptr i8, ptr %t1433, i32 0
  store i8 65, ptr %t1434
  %t1435 = getelementptr i8, ptr %t1433, i32 1
  store i8 66, ptr %t1435
  %t1436 = call i32 @col6forge_char_compare(ptr %t1432, i32 2, ptr %t1433, i32 2)
  %t1437 = icmp eq i32 %t1436, 0
  br i1 %t1437, label %if_then253, label %L40460
if_then253:
  store i32 1, ptr %t16
  br label %L40460
L40460:
  %t1438 = load i32, ptr %t16
  %t1439 = sub i32 %t1438, 1
  %t1440 = icmp slt i32 %t1439, 0
  br i1 %t1440, label %L20460, label %arith_if_zero254
arith_if_zero254:
  %t1441 = icmp eq i32 %t1439, 0
  br i1 %t1441, label %L10460, label %L20460
L30460:
  %t1442 = load i32, ptr %t12
  %t1443 = add i32 %t1442, 1
  store i32 %t1443, ptr %t12
  br label %bb306
bb306:
  %t1444 = load i32, ptr %t9
  %t1445 = load i32, ptr %t15
  %t1446 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1447 = alloca i32, i32 1
  %t1448 = getelementptr i32, ptr %t1447, i32 0
  store i32 %t1445, ptr %t1448
  %t1449 = alloca ptr, i32 1
  %t1450 = getelementptr ptr, ptr %t1449, i32 0
  store ptr %t1448, ptr %t1450
  %t1451 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1444, ptr %t1446, ptr %t1449, ptr %t1451, i32 1, i32 0)
  br label %bb307
bb307:
  %t1452 = load i32, ptr %t13
  %t1453 = icmp slt i32 %t1452, 0
  br i1 %t1453, label %L10460, label %arith_if_zero255
arith_if_zero255:
  %t1454 = icmp eq i32 %t1452, 0
  br i1 %t1454, label %L471, label %L20460
L10460:
  %t1455 = load i32, ptr %t10
  %t1456 = add i32 %t1455, 1
  store i32 %t1456, ptr %t10
  br label %bb309
bb309:
  %t1457 = load i32, ptr %t9
  %t1458 = load i32, ptr %t15
  %t1459 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1460 = alloca i32, i32 1
  %t1461 = getelementptr i32, ptr %t1460, i32 0
  store i32 %t1458, ptr %t1461
  %t1462 = alloca ptr, i32 1
  %t1463 = getelementptr ptr, ptr %t1462, i32 0
  store ptr %t1461, ptr %t1463
  %t1464 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1457, ptr %t1459, ptr %t1462, ptr %t1464, i32 1, i32 0)
  br label %bb310
bb310:
  br label %L471
L20460:
  %t1465 = load i32, ptr %t11
  %t1466 = add i32 %t1465, 1
  store i32 %t1466, ptr %t11
  br label %bb312
bb312:
  %t1467 = load i32, ptr %t9
  %t1468 = load i32, ptr %t15
  %t1469 = load i32, ptr %t16
  %t1470 = load i32, ptr %t17
  %t1471 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1472 = alloca i32, i32 3
  %t1473 = getelementptr i32, ptr %t1472, i32 0
  store i32 %t1468, ptr %t1473
  %t1474 = getelementptr i32, ptr %t1472, i32 1
  store i32 %t1469, ptr %t1474
  %t1475 = getelementptr i32, ptr %t1472, i32 2
  store i32 %t1470, ptr %t1475
  %t1476 = alloca ptr, i32 3
  %t1477 = getelementptr ptr, ptr %t1476, i32 0
  store ptr %t1473, ptr %t1477
  %t1478 = getelementptr ptr, ptr %t1476, i32 1
  store ptr %t1474, ptr %t1478
  %t1479 = getelementptr ptr, ptr %t1476, i32 2
  store ptr %t1475, ptr %t1479
  %t1480 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1467, ptr %t1471, ptr %t1476, ptr %t1480, i32 3, i32 0)
  br label %L471
L471:
  br label %bb314
bb314:
  store i32 47, ptr %t15
  %t1481 = load i32, ptr %t13
  %t1482 = icmp slt i32 %t1481, 0
  br i1 %t1482, label %L30470, label %arith_if_zero256
arith_if_zero256:
  %t1483 = icmp eq i32 %t1481, 0
  br i1 %t1483, label %L470, label %L30470
L470:
  br label %bb317
bb317:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1484 = alloca i8, i32 2
  %t1485 = getelementptr i8, ptr %t1484, i32 0
  store i8 43, ptr %t1485
  %t1486 = getelementptr i8, ptr %t1484, i32 1
  store i8 45, ptr %t1486
  %t1487 = alloca i32
  store i32 0, ptr %t1487
  br label %str_loop_cond257
str_loop_cond257:
  %t1488 = load i32, ptr %t1487
  %t1489 = icmp slt i32 %t1488, 2
  br i1 %t1489, label %str_loop_body258, label %str_loop_end262
str_loop_body258:
  %t1490 = icmp slt i32 %t1488, 2
  br i1 %t1490, label %str_copy259, label %str_pad260
str_copy259:
  %t1491 = getelementptr i8, ptr %t1484, i32 %t1488
  %t1492 = load i8, ptr %t1491
  %t1493 = getelementptr i8, ptr %t5, i32 %t1488
  store i8 %t1492, ptr %t1493
  br label %str_loop_inc261
str_pad260:
  %t1494 = getelementptr i8, ptr %t5, i32 %t1488
  store i8 32, ptr %t1494
  br label %str_loop_inc261
str_loop_inc261:
  %t1495 = add i32 %t1488, 1
  store i32 %t1495, ptr %t1487
  br label %str_loop_cond257
str_loop_end262:
  %t1496 = sext i32 2 to i64
  %t1497 = sub i64 %t1496, 1
  %t1498 = mul i64 %t1497, 1
  %t1499 = add i64 0, %t1498
  %t1500 = mul i64 %t1499, 2
  %t1501 = getelementptr i8, ptr %t4, i64 %t1500
  %t1502 = alloca i32
  store i32 0, ptr %t1502
  br label %str_loop_cond263
str_loop_cond263:
  %t1503 = load i32, ptr %t1502
  %t1504 = icmp slt i32 %t1503, 2
  br i1 %t1504, label %str_loop_body264, label %str_loop_end268
str_loop_body264:
  %t1505 = icmp slt i32 %t1503, 2
  br i1 %t1505, label %str_copy265, label %str_pad266
str_copy265:
  %t1506 = getelementptr i8, ptr %t5, i32 %t1503
  %t1507 = load i8, ptr %t1506
  %t1508 = getelementptr i8, ptr %t1501, i32 %t1503
  store i8 %t1507, ptr %t1508
  br label %str_loop_inc267
str_pad266:
  %t1509 = getelementptr i8, ptr %t1501, i32 %t1503
  store i8 32, ptr %t1509
  br label %str_loop_inc267
str_loop_inc267:
  %t1510 = add i32 %t1503, 1
  store i32 %t1510, ptr %t1502
  br label %str_loop_cond263
str_loop_end268:
  %t1511 = sext i32 2 to i64
  %t1512 = sub i64 %t1511, 1
  %t1513 = mul i64 %t1512, 1
  %t1514 = add i64 0, %t1513
  %t1515 = mul i64 %t1514, 2
  %t1516 = getelementptr i8, ptr %t4, i64 %t1515
  %t1517 = alloca i8, i32 2
  %t1518 = getelementptr i8, ptr %t1517, i32 0
  store i8 43, ptr %t1518
  %t1519 = getelementptr i8, ptr %t1517, i32 1
  store i8 45, ptr %t1519
  %t1520 = call i32 @col6forge_char_compare(ptr %t1516, i32 2, ptr %t1517, i32 2)
  %t1521 = icmp eq i32 %t1520, 0
  br i1 %t1521, label %if_then269, label %L40470
if_then269:
  store i32 1, ptr %t16
  br label %L40470
L40470:
  %t1522 = load i32, ptr %t16
  %t1523 = sub i32 %t1522, 1
  %t1524 = icmp slt i32 %t1523, 0
  br i1 %t1524, label %L20470, label %arith_if_zero270
arith_if_zero270:
  %t1525 = icmp eq i32 %t1523, 0
  br i1 %t1525, label %L10470, label %L20470
L30470:
  %t1526 = load i32, ptr %t12
  %t1527 = add i32 %t1526, 1
  store i32 %t1527, ptr %t12
  br label %bb324
bb324:
  %t1528 = load i32, ptr %t9
  %t1529 = load i32, ptr %t15
  %t1530 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1531 = alloca i32, i32 1
  %t1532 = getelementptr i32, ptr %t1531, i32 0
  store i32 %t1529, ptr %t1532
  %t1533 = alloca ptr, i32 1
  %t1534 = getelementptr ptr, ptr %t1533, i32 0
  store ptr %t1532, ptr %t1534
  %t1535 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1528, ptr %t1530, ptr %t1533, ptr %t1535, i32 1, i32 0)
  br label %bb325
bb325:
  %t1536 = load i32, ptr %t13
  %t1537 = icmp slt i32 %t1536, 0
  br i1 %t1537, label %L10470, label %arith_if_zero271
arith_if_zero271:
  %t1538 = icmp eq i32 %t1536, 0
  br i1 %t1538, label %L481, label %L20470
L10470:
  %t1539 = load i32, ptr %t10
  %t1540 = add i32 %t1539, 1
  store i32 %t1540, ptr %t10
  br label %bb327
bb327:
  %t1541 = load i32, ptr %t9
  %t1542 = load i32, ptr %t15
  %t1543 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1544 = alloca i32, i32 1
  %t1545 = getelementptr i32, ptr %t1544, i32 0
  store i32 %t1542, ptr %t1545
  %t1546 = alloca ptr, i32 1
  %t1547 = getelementptr ptr, ptr %t1546, i32 0
  store ptr %t1545, ptr %t1547
  %t1548 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1541, ptr %t1543, ptr %t1546, ptr %t1548, i32 1, i32 0)
  br label %bb328
bb328:
  br label %L481
L20470:
  %t1549 = load i32, ptr %t11
  %t1550 = add i32 %t1549, 1
  store i32 %t1550, ptr %t11
  br label %bb330
bb330:
  %t1551 = load i32, ptr %t9
  %t1552 = load i32, ptr %t15
  %t1553 = load i32, ptr %t16
  %t1554 = load i32, ptr %t17
  %t1555 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1556 = alloca i32, i32 3
  %t1557 = getelementptr i32, ptr %t1556, i32 0
  store i32 %t1552, ptr %t1557
  %t1558 = getelementptr i32, ptr %t1556, i32 1
  store i32 %t1553, ptr %t1558
  %t1559 = getelementptr i32, ptr %t1556, i32 2
  store i32 %t1554, ptr %t1559
  %t1560 = alloca ptr, i32 3
  %t1561 = getelementptr ptr, ptr %t1560, i32 0
  store ptr %t1557, ptr %t1561
  %t1562 = getelementptr ptr, ptr %t1560, i32 1
  store ptr %t1558, ptr %t1562
  %t1563 = getelementptr ptr, ptr %t1560, i32 2
  store ptr %t1559, ptr %t1563
  %t1564 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1551, ptr %t1555, ptr %t1560, ptr %t1564, i32 3, i32 0)
  br label %L481
L481:
  br label %bb332
bb332:
  store i32 48, ptr %t15
  %t1565 = load i32, ptr %t13
  %t1566 = icmp slt i32 %t1565, 0
  br i1 %t1566, label %L30480, label %arith_if_zero272
arith_if_zero272:
  %t1567 = icmp eq i32 %t1565, 0
  br i1 %t1567, label %L480, label %L30480
L480:
  br label %bb335
bb335:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1568 = sext i32 4 to i64
  %t1569 = sub i64 %t1568, 1
  %t1570 = mul i64 %t1569, 1
  %t1571 = add i64 0, %t1570
  %t1572 = mul i64 %t1571, 2
  %t1573 = getelementptr i8, ptr %t4, i64 %t1572
  %t1574 = alloca i8, i32 2
  %t1575 = getelementptr i8, ptr %t1574, i32 0
  store i8 50, ptr %t1575
  %t1576 = getelementptr i8, ptr %t1574, i32 1
  store i8 52, ptr %t1576
  %t1577 = alloca i32
  store i32 0, ptr %t1577
  br label %str_loop_cond273
str_loop_cond273:
  %t1578 = load i32, ptr %t1577
  %t1579 = icmp slt i32 %t1578, 2
  br i1 %t1579, label %str_loop_body274, label %str_loop_end278
str_loop_body274:
  %t1580 = icmp slt i32 %t1578, 2
  br i1 %t1580, label %str_copy275, label %str_pad276
str_copy275:
  %t1581 = getelementptr i8, ptr %t1574, i32 %t1578
  %t1582 = load i8, ptr %t1581
  %t1583 = getelementptr i8, ptr %t1573, i32 %t1578
  store i8 %t1582, ptr %t1583
  br label %str_loop_inc277
str_pad276:
  %t1584 = getelementptr i8, ptr %t1573, i32 %t1578
  store i8 32, ptr %t1584
  br label %str_loop_inc277
str_loop_inc277:
  %t1585 = add i32 %t1578, 1
  store i32 %t1585, ptr %t1577
  br label %str_loop_cond273
str_loop_end278:
  %t1586 = sext i32 3 to i64
  %t1587 = sub i64 %t1586, 1
  %t1588 = mul i64 %t1587, 1
  %t1589 = add i64 0, %t1588
  %t1590 = mul i64 %t1589, 2
  %t1591 = getelementptr i8, ptr %t4, i64 %t1590
  %t1592 = sext i32 4 to i64
  %t1593 = sub i64 %t1592, 1
  %t1594 = mul i64 %t1593, 1
  %t1595 = add i64 0, %t1594
  %t1596 = mul i64 %t1595, 2
  %t1597 = getelementptr i8, ptr %t4, i64 %t1596
  %t1598 = alloca i32
  store i32 0, ptr %t1598
  br label %str_loop_cond279
str_loop_cond279:
  %t1599 = load i32, ptr %t1598
  %t1600 = icmp slt i32 %t1599, 2
  br i1 %t1600, label %str_loop_body280, label %str_loop_end284
str_loop_body280:
  %t1601 = icmp slt i32 %t1599, 2
  br i1 %t1601, label %str_copy281, label %str_pad282
str_copy281:
  %t1602 = getelementptr i8, ptr %t1597, i32 %t1599
  %t1603 = load i8, ptr %t1602
  %t1604 = getelementptr i8, ptr %t1591, i32 %t1599
  store i8 %t1603, ptr %t1604
  br label %str_loop_inc283
str_pad282:
  %t1605 = getelementptr i8, ptr %t1591, i32 %t1599
  store i8 32, ptr %t1605
  br label %str_loop_inc283
str_loop_inc283:
  %t1606 = add i32 %t1599, 1
  store i32 %t1606, ptr %t1598
  br label %str_loop_cond279
str_loop_end284:
  %t1607 = sext i32 3 to i64
  %t1608 = sub i64 %t1607, 1
  %t1609 = mul i64 %t1608, 1
  %t1610 = add i64 0, %t1609
  %t1611 = mul i64 %t1610, 2
  %t1612 = getelementptr i8, ptr %t4, i64 %t1611
  %t1613 = alloca i8, i32 2
  %t1614 = getelementptr i8, ptr %t1613, i32 0
  store i8 50, ptr %t1614
  %t1615 = getelementptr i8, ptr %t1613, i32 1
  store i8 52, ptr %t1615
  %t1616 = call i32 @col6forge_char_compare(ptr %t1612, i32 2, ptr %t1613, i32 2)
  %t1617 = icmp eq i32 %t1616, 0
  br i1 %t1617, label %if_then285, label %L40480
if_then285:
  store i32 1, ptr %t16
  br label %L40480
L40480:
  %t1618 = load i32, ptr %t16
  %t1619 = sub i32 %t1618, 1
  %t1620 = icmp slt i32 %t1619, 0
  br i1 %t1620, label %L20480, label %arith_if_zero286
arith_if_zero286:
  %t1621 = icmp eq i32 %t1619, 0
  br i1 %t1621, label %L10480, label %L20480
L30480:
  %t1622 = load i32, ptr %t12
  %t1623 = add i32 %t1622, 1
  store i32 %t1623, ptr %t12
  br label %bb342
bb342:
  %t1624 = load i32, ptr %t9
  %t1625 = load i32, ptr %t15
  %t1626 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1627 = alloca i32, i32 1
  %t1628 = getelementptr i32, ptr %t1627, i32 0
  store i32 %t1625, ptr %t1628
  %t1629 = alloca ptr, i32 1
  %t1630 = getelementptr ptr, ptr %t1629, i32 0
  store ptr %t1628, ptr %t1630
  %t1631 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1624, ptr %t1626, ptr %t1629, ptr %t1631, i32 1, i32 0)
  br label %bb343
bb343:
  %t1632 = load i32, ptr %t13
  %t1633 = icmp slt i32 %t1632, 0
  br i1 %t1633, label %L10480, label %arith_if_zero287
arith_if_zero287:
  %t1634 = icmp eq i32 %t1632, 0
  br i1 %t1634, label %L491, label %L20480
L10480:
  %t1635 = load i32, ptr %t10
  %t1636 = add i32 %t1635, 1
  store i32 %t1636, ptr %t10
  br label %bb345
bb345:
  %t1637 = load i32, ptr %t9
  %t1638 = load i32, ptr %t15
  %t1639 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1640 = alloca i32, i32 1
  %t1641 = getelementptr i32, ptr %t1640, i32 0
  store i32 %t1638, ptr %t1641
  %t1642 = alloca ptr, i32 1
  %t1643 = getelementptr ptr, ptr %t1642, i32 0
  store ptr %t1641, ptr %t1643
  %t1644 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1637, ptr %t1639, ptr %t1642, ptr %t1644, i32 1, i32 0)
  br label %bb346
bb346:
  br label %L491
L20480:
  %t1645 = load i32, ptr %t11
  %t1646 = add i32 %t1645, 1
  store i32 %t1646, ptr %t11
  br label %bb348
bb348:
  %t1647 = load i32, ptr %t9
  %t1648 = load i32, ptr %t15
  %t1649 = load i32, ptr %t16
  %t1650 = load i32, ptr %t17
  %t1651 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1652 = alloca i32, i32 3
  %t1653 = getelementptr i32, ptr %t1652, i32 0
  store i32 %t1648, ptr %t1653
  %t1654 = getelementptr i32, ptr %t1652, i32 1
  store i32 %t1649, ptr %t1654
  %t1655 = getelementptr i32, ptr %t1652, i32 2
  store i32 %t1650, ptr %t1655
  %t1656 = alloca ptr, i32 3
  %t1657 = getelementptr ptr, ptr %t1656, i32 0
  store ptr %t1653, ptr %t1657
  %t1658 = getelementptr ptr, ptr %t1656, i32 1
  store ptr %t1654, ptr %t1658
  %t1659 = getelementptr ptr, ptr %t1656, i32 2
  store ptr %t1655, ptr %t1659
  %t1660 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1647, ptr %t1651, ptr %t1656, ptr %t1660, i32 3, i32 0)
  br label %L491
L491:
  br label %bb350
bb350:
  store i32 49, ptr %t15
  %t1661 = load i32, ptr %t13
  %t1662 = icmp slt i32 %t1661, 0
  br i1 %t1662, label %L30490, label %arith_if_zero288
arith_if_zero288:
  %t1663 = icmp eq i32 %t1661, 0
  br i1 %t1663, label %L490, label %L30490
L490:
  br label %bb353
bb353:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1664 = sext i32 1 to i64
  %t1665 = sub i64 %t1664, 1
  %t1666 = mul i64 %t1665, 1
  %t1667 = add i64 0, %t1666
  %t1668 = mul i64 %t1667, 2
  %t1669 = getelementptr i8, ptr %t6, i64 %t1668
  %t1670 = alloca i8, i32 2
  %t1671 = getelementptr i8, ptr %t1670, i32 0
  store i8 65, ptr %t1671
  %t1672 = getelementptr i8, ptr %t1670, i32 1
  store i8 66, ptr %t1672
  %t1673 = alloca i32
  store i32 0, ptr %t1673
  br label %str_loop_cond289
str_loop_cond289:
  %t1674 = load i32, ptr %t1673
  %t1675 = icmp slt i32 %t1674, 2
  br i1 %t1675, label %str_loop_body290, label %str_loop_end294
str_loop_body290:
  %t1676 = icmp slt i32 %t1674, 2
  br i1 %t1676, label %str_copy291, label %str_pad292
str_copy291:
  %t1677 = getelementptr i8, ptr %t1670, i32 %t1674
  %t1678 = load i8, ptr %t1677
  %t1679 = getelementptr i8, ptr %t1669, i32 %t1674
  store i8 %t1678, ptr %t1679
  br label %str_loop_inc293
str_pad292:
  %t1680 = getelementptr i8, ptr %t1669, i32 %t1674
  store i8 32, ptr %t1680
  br label %str_loop_inc293
str_loop_inc293:
  %t1681 = add i32 %t1674, 1
  store i32 %t1681, ptr %t1673
  br label %str_loop_cond289
str_loop_end294:
  %t1682 = sext i32 1 to i64
  %t1683 = sub i64 %t1682, 1
  %t1684 = mul i64 %t1683, 1
  %t1685 = add i64 0, %t1684
  %t1686 = mul i64 %t1685, 2
  %t1687 = getelementptr i8, ptr %t6, i64 %t1686
  %t1688 = alloca i32
  store i32 0, ptr %t1688
  br label %str_loop_cond295
str_loop_cond295:
  %t1689 = load i32, ptr %t1688
  %t1690 = icmp slt i32 %t1689, 2
  br i1 %t1690, label %str_loop_body296, label %str_loop_end300
str_loop_body296:
  %t1691 = icmp slt i32 %t1689, 2
  br i1 %t1691, label %str_copy297, label %str_pad298
str_copy297:
  %t1692 = getelementptr i8, ptr %t1687, i32 %t1689
  %t1693 = load i8, ptr %t1692
  %t1694 = getelementptr i8, ptr %t7, i32 %t1689
  store i8 %t1693, ptr %t1694
  br label %str_loop_inc299
str_pad298:
  %t1695 = getelementptr i8, ptr %t7, i32 %t1689
  store i8 32, ptr %t1695
  br label %str_loop_inc299
str_loop_inc299:
  %t1696 = add i32 %t1689, 1
  store i32 %t1696, ptr %t1688
  br label %str_loop_cond295
str_loop_end300:
  %t1697 = alloca i8, i32 2
  %t1698 = getelementptr i8, ptr %t1697, i32 0
  store i8 65, ptr %t1698
  %t1699 = getelementptr i8, ptr %t1697, i32 1
  store i8 66, ptr %t1699
  %t1700 = call i32 @col6forge_char_compare(ptr %t7, i32 2, ptr %t1697, i32 2)
  %t1701 = icmp eq i32 %t1700, 0
  br i1 %t1701, label %if_then301, label %L40490
if_then301:
  store i32 1, ptr %t16
  br label %L40490
L40490:
  %t1702 = load i32, ptr %t16
  %t1703 = sub i32 %t1702, 1
  %t1704 = icmp slt i32 %t1703, 0
  br i1 %t1704, label %L20490, label %arith_if_zero302
arith_if_zero302:
  %t1705 = icmp eq i32 %t1703, 0
  br i1 %t1705, label %L10490, label %L20490
L30490:
  %t1706 = load i32, ptr %t12
  %t1707 = add i32 %t1706, 1
  store i32 %t1707, ptr %t12
  br label %bb360
bb360:
  %t1708 = load i32, ptr %t9
  %t1709 = load i32, ptr %t15
  %t1710 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1711 = alloca i32, i32 1
  %t1712 = getelementptr i32, ptr %t1711, i32 0
  store i32 %t1709, ptr %t1712
  %t1713 = alloca ptr, i32 1
  %t1714 = getelementptr ptr, ptr %t1713, i32 0
  store ptr %t1712, ptr %t1714
  %t1715 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1708, ptr %t1710, ptr %t1713, ptr %t1715, i32 1, i32 0)
  br label %bb361
bb361:
  %t1716 = load i32, ptr %t13
  %t1717 = icmp slt i32 %t1716, 0
  br i1 %t1717, label %L10490, label %arith_if_zero303
arith_if_zero303:
  %t1718 = icmp eq i32 %t1716, 0
  br i1 %t1718, label %L501, label %L20490
L10490:
  %t1719 = load i32, ptr %t10
  %t1720 = add i32 %t1719, 1
  store i32 %t1720, ptr %t10
  br label %bb363
bb363:
  %t1721 = load i32, ptr %t9
  %t1722 = load i32, ptr %t15
  %t1723 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1724 = alloca i32, i32 1
  %t1725 = getelementptr i32, ptr %t1724, i32 0
  store i32 %t1722, ptr %t1725
  %t1726 = alloca ptr, i32 1
  %t1727 = getelementptr ptr, ptr %t1726, i32 0
  store ptr %t1725, ptr %t1727
  %t1728 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1721, ptr %t1723, ptr %t1726, ptr %t1728, i32 1, i32 0)
  br label %bb364
bb364:
  br label %L501
L20490:
  %t1729 = load i32, ptr %t11
  %t1730 = add i32 %t1729, 1
  store i32 %t1730, ptr %t11
  br label %bb366
bb366:
  %t1731 = load i32, ptr %t9
  %t1732 = load i32, ptr %t15
  %t1733 = load i32, ptr %t16
  %t1734 = load i32, ptr %t17
  %t1735 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1736 = alloca i32, i32 3
  %t1737 = getelementptr i32, ptr %t1736, i32 0
  store i32 %t1732, ptr %t1737
  %t1738 = getelementptr i32, ptr %t1736, i32 1
  store i32 %t1733, ptr %t1738
  %t1739 = getelementptr i32, ptr %t1736, i32 2
  store i32 %t1734, ptr %t1739
  %t1740 = alloca ptr, i32 3
  %t1741 = getelementptr ptr, ptr %t1740, i32 0
  store ptr %t1737, ptr %t1741
  %t1742 = getelementptr ptr, ptr %t1740, i32 1
  store ptr %t1738, ptr %t1742
  %t1743 = getelementptr ptr, ptr %t1740, i32 2
  store ptr %t1739, ptr %t1743
  %t1744 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1731, ptr %t1735, ptr %t1740, ptr %t1744, i32 3, i32 0)
  br label %L501
L501:
  br label %bb368
bb368:
  %t1745 = sext i32 2 to i64
  %t1746 = sub i64 %t1745, 1
  %t1747 = mul i64 %t1746, 1
  %t1748 = add i64 0, %t1747
  %t1749 = mul i64 %t1748, 2
  %t1750 = getelementptr i8, ptr %t6, i64 %t1749
  %t1751 = alloca i8, i32 2
  %t1752 = getelementptr i8, ptr %t1751, i32 0
  store i8 90, ptr %t1752
  %t1753 = getelementptr i8, ptr %t1751, i32 1
  store i8 65, ptr %t1753
  %t1754 = alloca i32
  store i32 0, ptr %t1754
  br label %str_loop_cond304
str_loop_cond304:
  %t1755 = load i32, ptr %t1754
  %t1756 = icmp slt i32 %t1755, 2
  br i1 %t1756, label %str_loop_body305, label %str_loop_end309
str_loop_body305:
  %t1757 = icmp slt i32 %t1755, 2
  br i1 %t1757, label %str_copy306, label %str_pad307
str_copy306:
  %t1758 = getelementptr i8, ptr %t1751, i32 %t1755
  %t1759 = load i8, ptr %t1758
  %t1760 = getelementptr i8, ptr %t1750, i32 %t1755
  store i8 %t1759, ptr %t1760
  br label %str_loop_inc308
str_pad307:
  %t1761 = getelementptr i8, ptr %t1750, i32 %t1755
  store i8 32, ptr %t1761
  br label %str_loop_inc308
str_loop_inc308:
  %t1762 = add i32 %t1755, 1
  store i32 %t1762, ptr %t1754
  br label %str_loop_cond304
str_loop_end309:
  %t1763 = sext i32 3 to i64
  %t1764 = sub i64 %t1763, 1
  %t1765 = mul i64 %t1764, 1
  %t1766 = add i64 0, %t1765
  %t1767 = mul i64 %t1766, 2
  %t1768 = getelementptr i8, ptr %t6, i64 %t1767
  %t1769 = alloca i8, i32 2
  %t1770 = getelementptr i8, ptr %t1769, i32 0
  store i8 90, ptr %t1770
  %t1771 = getelementptr i8, ptr %t1769, i32 1
  store i8 49, ptr %t1771
  %t1772 = alloca i32
  store i32 0, ptr %t1772
  br label %str_loop_cond310
str_loop_cond310:
  %t1773 = load i32, ptr %t1772
  %t1774 = icmp slt i32 %t1773, 2
  br i1 %t1774, label %str_loop_body311, label %str_loop_end315
str_loop_body311:
  %t1775 = icmp slt i32 %t1773, 2
  br i1 %t1775, label %str_copy312, label %str_pad313
str_copy312:
  %t1776 = getelementptr i8, ptr %t1769, i32 %t1773
  %t1777 = load i8, ptr %t1776
  %t1778 = getelementptr i8, ptr %t1768, i32 %t1773
  store i8 %t1777, ptr %t1778
  br label %str_loop_inc314
str_pad313:
  %t1779 = getelementptr i8, ptr %t1768, i32 %t1773
  store i8 32, ptr %t1779
  br label %str_loop_inc314
str_loop_inc314:
  %t1780 = add i32 %t1773, 1
  store i32 %t1780, ptr %t1772
  br label %str_loop_cond310
str_loop_end315:
  %t1781 = alloca i8, i32 2
  %t1782 = getelementptr i8, ptr %t1781, i32 0
  store i8 90, ptr %t1782
  %t1783 = getelementptr i8, ptr %t1781, i32 1
  store i8 65, ptr %t1783
  %t1784 = alloca i32
  store i32 0, ptr %t1784
  br label %str_loop_cond316
str_loop_cond316:
  %t1785 = load i32, ptr %t1784
  %t1786 = icmp slt i32 %t1785, 2
  br i1 %t1786, label %str_loop_body317, label %str_loop_end321
str_loop_body317:
  %t1787 = icmp slt i32 %t1785, 2
  br i1 %t1787, label %str_copy318, label %str_pad319
str_copy318:
  %t1788 = getelementptr i8, ptr %t1781, i32 %t1785
  %t1789 = load i8, ptr %t1788
  %t1790 = getelementptr i8, ptr %t5, i32 %t1785
  store i8 %t1789, ptr %t1790
  br label %str_loop_inc320
str_pad319:
  %t1791 = getelementptr i8, ptr %t5, i32 %t1785
  store i8 32, ptr %t1791
  br label %str_loop_inc320
str_loop_inc320:
  %t1792 = add i32 %t1785, 1
  store i32 %t1792, ptr %t1784
  br label %str_loop_cond316
str_loop_end321:
  %t1793 = alloca i8, i32 2
  %t1794 = getelementptr i8, ptr %t1793, i32 0
  store i8 90, ptr %t1794
  %t1795 = getelementptr i8, ptr %t1793, i32 1
  store i8 49, ptr %t1795
  %t1796 = alloca i32
  store i32 0, ptr %t1796
  br label %str_loop_cond322
str_loop_cond322:
  %t1797 = load i32, ptr %t1796
  %t1798 = icmp slt i32 %t1797, 2
  br i1 %t1798, label %str_loop_body323, label %str_loop_end327
str_loop_body323:
  %t1799 = icmp slt i32 %t1797, 2
  br i1 %t1799, label %str_copy324, label %str_pad325
str_copy324:
  %t1800 = getelementptr i8, ptr %t1793, i32 %t1797
  %t1801 = load i8, ptr %t1800
  %t1802 = getelementptr i8, ptr %t7, i32 %t1797
  store i8 %t1801, ptr %t1802
  br label %str_loop_inc326
str_pad325:
  %t1803 = getelementptr i8, ptr %t7, i32 %t1797
  store i8 32, ptr %t1803
  br label %str_loop_inc326
str_loop_inc326:
  %t1804 = add i32 %t1797, 1
  store i32 %t1804, ptr %t1796
  br label %str_loop_cond322
str_loop_end327:
  store i32 50, ptr %t15
  %t1805 = load i32, ptr %t13
  %t1806 = icmp slt i32 %t1805, 0
  br i1 %t1806, label %L30500, label %arith_if_zero328
arith_if_zero328:
  %t1807 = icmp eq i32 %t1805, 0
  br i1 %t1807, label %L500, label %L30500
L500:
  br label %bb375
bb375:
  store i32 1, ptr %t16
  store i32 3, ptr %t17
  %t1808 = sext i32 2 to i64
  %t1809 = sub i64 %t1808, 1
  %t1810 = mul i64 %t1809, 1
  %t1811 = add i64 0, %t1810
  %t1812 = mul i64 %t1811, 2
  %t1813 = getelementptr i8, ptr %t6, i64 %t1812
  %t1814 = alloca i8, i32 2
  %t1815 = getelementptr i8, ptr %t1814, i32 0
  store i8 90, ptr %t1815
  %t1816 = getelementptr i8, ptr %t1814, i32 1
  store i8 49, ptr %t1816
  %t1817 = call i32 @col6forge_char_compare(ptr %t1813, i32 2, ptr %t1814, i32 2)
  %t1818 = icmp eq i32 %t1817, 0
  br i1 %t1818, label %if_then329, label %bb378
if_then329:
  %t1819 = load i32, ptr %t16
  %t1820 = mul i32 %t1819, 2
  store i32 %t1820, ptr %t16
  br label %bb378
bb378:
  %t1821 = alloca i8, i32 2
  %t1822 = getelementptr i8, ptr %t1821, i32 0
  store i8 90, ptr %t1822
  %t1823 = getelementptr i8, ptr %t1821, i32 1
  store i8 65, ptr %t1823
  %t1824 = sext i32 3 to i64
  %t1825 = sub i64 %t1824, 1
  %t1826 = mul i64 %t1825, 1
  %t1827 = add i64 0, %t1826
  %t1828 = mul i64 %t1827, 2
  %t1829 = getelementptr i8, ptr %t6, i64 %t1828
  %t1830 = call i32 @col6forge_char_compare(ptr %t1821, i32 2, ptr %t1829, i32 2)
  %t1831 = icmp ne i32 %t1830, 0
  br i1 %t1831, label %if_then330, label %L40500
if_then330:
  %t1832 = load i32, ptr %t16
  %t1833 = mul i32 %t1832, 3
  store i32 %t1833, ptr %t16
  br label %L40500
L40500:
  %t1834 = load i32, ptr %t16
  %t1835 = sub i32 %t1834, 3
  %t1836 = icmp slt i32 %t1835, 0
  br i1 %t1836, label %L20500, label %arith_if_zero331
arith_if_zero331:
  %t1837 = icmp eq i32 %t1835, 0
  br i1 %t1837, label %L10500, label %L20500
L30500:
  %t1838 = load i32, ptr %t12
  %t1839 = add i32 %t1838, 1
  store i32 %t1839, ptr %t12
  br label %bb381
bb381:
  %t1840 = load i32, ptr %t9
  %t1841 = load i32, ptr %t15
  %t1842 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1843 = alloca i32, i32 1
  %t1844 = getelementptr i32, ptr %t1843, i32 0
  store i32 %t1841, ptr %t1844
  %t1845 = alloca ptr, i32 1
  %t1846 = getelementptr ptr, ptr %t1845, i32 0
  store ptr %t1844, ptr %t1846
  %t1847 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1840, ptr %t1842, ptr %t1845, ptr %t1847, i32 1, i32 0)
  br label %bb382
bb382:
  %t1848 = load i32, ptr %t13
  %t1849 = icmp slt i32 %t1848, 0
  br i1 %t1849, label %L10500, label %arith_if_zero332
arith_if_zero332:
  %t1850 = icmp eq i32 %t1848, 0
  br i1 %t1850, label %L511, label %L20500
L10500:
  %t1851 = load i32, ptr %t10
  %t1852 = add i32 %t1851, 1
  store i32 %t1852, ptr %t10
  br label %bb384
bb384:
  %t1853 = load i32, ptr %t9
  %t1854 = load i32, ptr %t15
  %t1855 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1856 = alloca i32, i32 1
  %t1857 = getelementptr i32, ptr %t1856, i32 0
  store i32 %t1854, ptr %t1857
  %t1858 = alloca ptr, i32 1
  %t1859 = getelementptr ptr, ptr %t1858, i32 0
  store ptr %t1857, ptr %t1859
  %t1860 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1853, ptr %t1855, ptr %t1858, ptr %t1860, i32 1, i32 0)
  br label %bb385
bb385:
  br label %L511
L20500:
  %t1861 = load i32, ptr %t11
  %t1862 = add i32 %t1861, 1
  store i32 %t1862, ptr %t11
  br label %bb387
bb387:
  %t1863 = load i32, ptr %t9
  %t1864 = load i32, ptr %t15
  %t1865 = load i32, ptr %t16
  %t1866 = load i32, ptr %t17
  %t1867 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1868 = alloca i32, i32 3
  %t1869 = getelementptr i32, ptr %t1868, i32 0
  store i32 %t1864, ptr %t1869
  %t1870 = getelementptr i32, ptr %t1868, i32 1
  store i32 %t1865, ptr %t1870
  %t1871 = getelementptr i32, ptr %t1868, i32 2
  store i32 %t1866, ptr %t1871
  %t1872 = alloca ptr, i32 3
  %t1873 = getelementptr ptr, ptr %t1872, i32 0
  store ptr %t1869, ptr %t1873
  %t1874 = getelementptr ptr, ptr %t1872, i32 1
  store ptr %t1870, ptr %t1874
  %t1875 = getelementptr ptr, ptr %t1872, i32 2
  store ptr %t1871, ptr %t1875
  %t1876 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1863, ptr %t1867, ptr %t1872, ptr %t1876, i32 3, i32 0)
  br label %L511
L511:
  br label %bb389
bb389:
  store i32 51, ptr %t15
  %t1877 = load i32, ptr %t13
  %t1878 = icmp slt i32 %t1877, 0
  br i1 %t1878, label %L30510, label %arith_if_zero333
arith_if_zero333:
  %t1879 = icmp eq i32 %t1877, 0
  br i1 %t1879, label %L510, label %L30510
L510:
  br label %bb392
bb392:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1880 = sext i32 2 to i64
  %t1881 = sub i64 %t1880, 1
  %t1882 = mul i64 %t1881, 1
  %t1883 = add i64 0, %t1882
  %t1884 = mul i64 %t1883, 2
  %t1885 = getelementptr i8, ptr %t6, i64 %t1884
  %t1886 = call i32 @col6forge_char_compare(ptr %t1885, i32 2, ptr %t7, i32 2)
  %t1887 = icmp sle i32 %t1886, 0
  br i1 %t1887, label %if_then334, label %bb395
if_then334:
  %t1888 = load i32, ptr %t16
  %t1889 = add i32 %t1888, 1
  store i32 %t1889, ptr %t16
  br label %bb395
bb395:
  %t1890 = sext i32 3 to i64
  %t1891 = sub i64 %t1890, 1
  %t1892 = mul i64 %t1891, 1
  %t1893 = add i64 0, %t1892
  %t1894 = mul i64 %t1893, 2
  %t1895 = getelementptr i8, ptr %t6, i64 %t1894
  %t1896 = call i32 @col6forge_char_compare(ptr %t5, i32 2, ptr %t1895, i32 2)
  %t1897 = icmp sge i32 %t1896, 0
  br i1 %t1897, label %if_then335, label %L40510
if_then335:
  %t1898 = load i32, ptr %t16
  %t1899 = add i32 %t1898, 1
  store i32 %t1899, ptr %t16
  br label %L40510
L40510:
  %t1900 = load i32, ptr %t16
  %t1901 = sub i32 %t1900, 1
  %t1902 = icmp slt i32 %t1901, 0
  br i1 %t1902, label %L20510, label %arith_if_zero336
arith_if_zero336:
  %t1903 = icmp eq i32 %t1901, 0
  br i1 %t1903, label %L10510, label %L20510
L30510:
  %t1904 = load i32, ptr %t12
  %t1905 = add i32 %t1904, 1
  store i32 %t1905, ptr %t12
  br label %bb398
bb398:
  %t1906 = load i32, ptr %t9
  %t1907 = load i32, ptr %t15
  %t1908 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1909 = alloca i32, i32 1
  %t1910 = getelementptr i32, ptr %t1909, i32 0
  store i32 %t1907, ptr %t1910
  %t1911 = alloca ptr, i32 1
  %t1912 = getelementptr ptr, ptr %t1911, i32 0
  store ptr %t1910, ptr %t1912
  %t1913 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1906, ptr %t1908, ptr %t1911, ptr %t1913, i32 1, i32 0)
  br label %bb399
bb399:
  %t1914 = load i32, ptr %t13
  %t1915 = icmp slt i32 %t1914, 0
  br i1 %t1915, label %L10510, label %arith_if_zero337
arith_if_zero337:
  %t1916 = icmp eq i32 %t1914, 0
  br i1 %t1916, label %L521, label %L20510
L10510:
  %t1917 = load i32, ptr %t10
  %t1918 = add i32 %t1917, 1
  store i32 %t1918, ptr %t10
  br label %bb401
bb401:
  %t1919 = load i32, ptr %t9
  %t1920 = load i32, ptr %t15
  %t1921 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1922 = alloca i32, i32 1
  %t1923 = getelementptr i32, ptr %t1922, i32 0
  store i32 %t1920, ptr %t1923
  %t1924 = alloca ptr, i32 1
  %t1925 = getelementptr ptr, ptr %t1924, i32 0
  store ptr %t1923, ptr %t1925
  %t1926 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1919, ptr %t1921, ptr %t1924, ptr %t1926, i32 1, i32 0)
  br label %bb402
bb402:
  br label %L521
L20510:
  %t1927 = load i32, ptr %t11
  %t1928 = add i32 %t1927, 1
  store i32 %t1928, ptr %t11
  br label %bb404
bb404:
  %t1929 = load i32, ptr %t9
  %t1930 = load i32, ptr %t15
  %t1931 = load i32, ptr %t16
  %t1932 = load i32, ptr %t17
  %t1933 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1934 = alloca i32, i32 3
  %t1935 = getelementptr i32, ptr %t1934, i32 0
  store i32 %t1930, ptr %t1935
  %t1936 = getelementptr i32, ptr %t1934, i32 1
  store i32 %t1931, ptr %t1936
  %t1937 = getelementptr i32, ptr %t1934, i32 2
  store i32 %t1932, ptr %t1937
  %t1938 = alloca ptr, i32 3
  %t1939 = getelementptr ptr, ptr %t1938, i32 0
  store ptr %t1935, ptr %t1939
  %t1940 = getelementptr ptr, ptr %t1938, i32 1
  store ptr %t1936, ptr %t1940
  %t1941 = getelementptr ptr, ptr %t1938, i32 2
  store ptr %t1937, ptr %t1941
  %t1942 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1929, ptr %t1933, ptr %t1938, ptr %t1942, i32 3, i32 0)
  br label %L521
L521:
  br label %bb406
bb406:
  store i32 52, ptr %t15
  %t1943 = load i32, ptr %t13
  %t1944 = icmp slt i32 %t1943, 0
  br i1 %t1944, label %L30520, label %arith_if_zero338
arith_if_zero338:
  %t1945 = icmp eq i32 %t1943, 0
  br i1 %t1945, label %L520, label %L30520
L520:
  br label %bb409
bb409:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t1946 = sext i32 2 to i64
  %t1947 = sub i64 %t1946, 1
  %t1948 = mul i64 %t1947, 1
  %t1949 = add i64 0, %t1948
  %t1950 = mul i64 %t1949, 2
  %t1951 = getelementptr i8, ptr %t6, i64 %t1950
  %t1952 = sext i32 3 to i64
  %t1953 = sub i64 %t1952, 1
  %t1954 = mul i64 %t1953, 1
  %t1955 = add i64 0, %t1954
  %t1956 = mul i64 %t1955, 2
  %t1957 = getelementptr i8, ptr %t6, i64 %t1956
  %t1958 = call i32 @col6forge_char_compare(ptr %t1951, i32 2, ptr %t1957, i32 2)
  %t1959 = icmp slt i32 %t1958, 0
  br i1 %t1959, label %if_then339, label %bb412
if_then339:
  %t1960 = load i32, ptr %t16
  %t1961 = add i32 %t1960, 1
  store i32 %t1961, ptr %t16
  br label %bb412
bb412:
  %t1962 = sext i32 2 to i64
  %t1963 = sub i64 %t1962, 1
  %t1964 = mul i64 %t1963, 1
  %t1965 = add i64 0, %t1964
  %t1966 = mul i64 %t1965, 2
  %t1967 = getelementptr i8, ptr %t6, i64 %t1966
  %t1968 = sext i32 3 to i64
  %t1969 = sub i64 %t1968, 1
  %t1970 = mul i64 %t1969, 1
  %t1971 = add i64 0, %t1970
  %t1972 = mul i64 %t1971, 2
  %t1973 = getelementptr i8, ptr %t6, i64 %t1972
  %t1974 = call i32 @col6forge_char_compare(ptr %t1967, i32 2, ptr %t1973, i32 2)
  %t1975 = icmp sgt i32 %t1974, 0
  br i1 %t1975, label %if_then340, label %L40520
if_then340:
  %t1976 = load i32, ptr %t16
  %t1977 = add i32 %t1976, 1
  store i32 %t1977, ptr %t16
  br label %L40520
L40520:
  %t1978 = load i32, ptr %t16
  %t1979 = sub i32 %t1978, 1
  %t1980 = icmp slt i32 %t1979, 0
  br i1 %t1980, label %L20520, label %arith_if_zero341
arith_if_zero341:
  %t1981 = icmp eq i32 %t1979, 0
  br i1 %t1981, label %L10520, label %L20520
L30520:
  %t1982 = load i32, ptr %t12
  %t1983 = add i32 %t1982, 1
  store i32 %t1983, ptr %t12
  br label %bb415
bb415:
  %t1984 = load i32, ptr %t9
  %t1985 = load i32, ptr %t15
  %t1986 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1987 = alloca i32, i32 1
  %t1988 = getelementptr i32, ptr %t1987, i32 0
  store i32 %t1985, ptr %t1988
  %t1989 = alloca ptr, i32 1
  %t1990 = getelementptr ptr, ptr %t1989, i32 0
  store ptr %t1988, ptr %t1990
  %t1991 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1984, ptr %t1986, ptr %t1989, ptr %t1991, i32 1, i32 0)
  br label %bb416
bb416:
  %t1992 = load i32, ptr %t13
  %t1993 = icmp slt i32 %t1992, 0
  br i1 %t1993, label %L10520, label %arith_if_zero342
arith_if_zero342:
  %t1994 = icmp eq i32 %t1992, 0
  br i1 %t1994, label %L531, label %L20520
L10520:
  %t1995 = load i32, ptr %t10
  %t1996 = add i32 %t1995, 1
  store i32 %t1996, ptr %t10
  br label %bb418
bb418:
  %t1997 = load i32, ptr %t9
  %t1998 = load i32, ptr %t15
  %t1999 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2000 = alloca i32, i32 1
  %t2001 = getelementptr i32, ptr %t2000, i32 0
  store i32 %t1998, ptr %t2001
  %t2002 = alloca ptr, i32 1
  %t2003 = getelementptr ptr, ptr %t2002, i32 0
  store ptr %t2001, ptr %t2003
  %t2004 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1997, ptr %t1999, ptr %t2002, ptr %t2004, i32 1, i32 0)
  br label %bb419
bb419:
  br label %L531
L20520:
  %t2005 = load i32, ptr %t11
  %t2006 = add i32 %t2005, 1
  store i32 %t2006, ptr %t11
  br label %bb421
bb421:
  %t2007 = load i32, ptr %t9
  %t2008 = load i32, ptr %t15
  %t2009 = load i32, ptr %t16
  %t2010 = load i32, ptr %t17
  %t2011 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2012 = alloca i32, i32 3
  %t2013 = getelementptr i32, ptr %t2012, i32 0
  store i32 %t2008, ptr %t2013
  %t2014 = getelementptr i32, ptr %t2012, i32 1
  store i32 %t2009, ptr %t2014
  %t2015 = getelementptr i32, ptr %t2012, i32 2
  store i32 %t2010, ptr %t2015
  %t2016 = alloca ptr, i32 3
  %t2017 = getelementptr ptr, ptr %t2016, i32 0
  store ptr %t2013, ptr %t2017
  %t2018 = getelementptr ptr, ptr %t2016, i32 1
  store ptr %t2014, ptr %t2018
  %t2019 = getelementptr ptr, ptr %t2016, i32 2
  store ptr %t2015, ptr %t2019
  %t2020 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2007, ptr %t2011, ptr %t2016, ptr %t2020, i32 3, i32 0)
  br label %L531
L531:
  br label %bb423
bb423:
  store i32 53, ptr %t15
  %t2021 = load i32, ptr %t13
  %t2022 = icmp slt i32 %t2021, 0
  br i1 %t2022, label %L30530, label %arith_if_zero343
arith_if_zero343:
  %t2023 = icmp eq i32 %t2021, 0
  br i1 %t2023, label %L530, label %L30530
L530:
  br label %bb426
bb426:
  store i32 1, ptr %t16
  store i32 30, ptr %t17
  %t2024 = sext i32 5 to i64
  %t2025 = sub i64 %t2024, 1
  %t2026 = mul i64 %t2025, 1
  %t2027 = add i64 0, %t2026
  %t2028 = mul i64 %t2027, 2
  %t2029 = getelementptr i8, ptr %t4, i64 %t2028
  %t2030 = alloca i8, i32 2
  %t2031 = getelementptr i8, ptr %t2030, i32 0
  store i8 32, ptr %t2031
  %t2032 = getelementptr i8, ptr %t2030, i32 1
  store i8 32, ptr %t2032
  %t2033 = call i32 @col6forge_char_compare(ptr %t2029, i32 2, ptr %t2030, i32 2)
  %t2034 = icmp eq i32 %t2033, 0
  br i1 %t2034, label %if_then344, label %bb429
if_then344:
  %t2035 = load i32, ptr %t16
  %t2036 = mul i32 %t2035, 2
  store i32 %t2036, ptr %t16
  br label %bb429
bb429:
  %t2037 = sext i32 5 to i64
  %t2038 = sub i64 %t2037, 1
  %t2039 = mul i64 %t2038, 1
  %t2040 = add i64 0, %t2039
  %t2041 = mul i64 %t2040, 2
  %t2042 = getelementptr i8, ptr %t6, i64 %t2041
  %t2043 = alloca i8, i32 2
  %t2044 = getelementptr i8, ptr %t2043, i32 0
  store i8 32, ptr %t2044
  %t2045 = getelementptr i8, ptr %t2043, i32 1
  store i8 32, ptr %t2045
  %t2046 = call i32 @col6forge_char_compare(ptr %t2042, i32 2, ptr %t2043, i32 2)
  %t2047 = icmp eq i32 %t2046, 0
  br i1 %t2047, label %if_then345, label %bb430
if_then345:
  %t2048 = load i32, ptr %t16
  %t2049 = mul i32 %t2048, 3
  store i32 %t2049, ptr %t16
  br label %bb430
bb430:
  %t2050 = sext i32 5 to i64
  %t2051 = sub i64 %t2050, 1
  %t2052 = mul i64 %t2051, 1
  %t2053 = add i64 0, %t2052
  %t2054 = mul i64 %t2053, 2
  %t2055 = getelementptr i8, ptr %t6, i64 %t2054
  %t2056 = sext i32 5 to i64
  %t2057 = sub i64 %t2056, 1
  %t2058 = mul i64 %t2057, 1
  %t2059 = add i64 0, %t2058
  %t2060 = mul i64 %t2059, 2
  %t2061 = getelementptr i8, ptr %t4, i64 %t2060
  %t2062 = call i32 @col6forge_char_compare(ptr %t2055, i32 2, ptr %t2061, i32 2)
  %t2063 = icmp eq i32 %t2062, 0
  br i1 %t2063, label %if_then346, label %L40530
if_then346:
  %t2064 = load i32, ptr %t16
  %t2065 = mul i32 %t2064, 5
  store i32 %t2065, ptr %t16
  br label %L40530
L40530:
  %t2066 = load i32, ptr %t16
  %t2067 = sub i32 %t2066, 30
  %t2068 = icmp slt i32 %t2067, 0
  br i1 %t2068, label %L20530, label %arith_if_zero347
arith_if_zero347:
  %t2069 = icmp eq i32 %t2067, 0
  br i1 %t2069, label %L10530, label %L20530
L30530:
  %t2070 = load i32, ptr %t12
  %t2071 = add i32 %t2070, 1
  store i32 %t2071, ptr %t12
  br label %bb433
bb433:
  %t2072 = load i32, ptr %t9
  %t2073 = load i32, ptr %t15
  %t2074 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2075 = alloca i32, i32 1
  %t2076 = getelementptr i32, ptr %t2075, i32 0
  store i32 %t2073, ptr %t2076
  %t2077 = alloca ptr, i32 1
  %t2078 = getelementptr ptr, ptr %t2077, i32 0
  store ptr %t2076, ptr %t2078
  %t2079 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2072, ptr %t2074, ptr %t2077, ptr %t2079, i32 1, i32 0)
  br label %bb434
bb434:
  %t2080 = load i32, ptr %t13
  %t2081 = icmp slt i32 %t2080, 0
  br i1 %t2081, label %L10530, label %arith_if_zero348
arith_if_zero348:
  %t2082 = icmp eq i32 %t2080, 0
  br i1 %t2082, label %L541, label %L20530
L10530:
  %t2083 = load i32, ptr %t10
  %t2084 = add i32 %t2083, 1
  store i32 %t2084, ptr %t10
  br label %bb436
bb436:
  %t2085 = load i32, ptr %t9
  %t2086 = load i32, ptr %t15
  %t2087 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2088 = alloca i32, i32 1
  %t2089 = getelementptr i32, ptr %t2088, i32 0
  store i32 %t2086, ptr %t2089
  %t2090 = alloca ptr, i32 1
  %t2091 = getelementptr ptr, ptr %t2090, i32 0
  store ptr %t2089, ptr %t2091
  %t2092 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2085, ptr %t2087, ptr %t2090, ptr %t2092, i32 1, i32 0)
  br label %bb437
bb437:
  br label %L541
L20530:
  %t2093 = load i32, ptr %t11
  %t2094 = add i32 %t2093, 1
  store i32 %t2094, ptr %t11
  br label %bb439
bb439:
  %t2095 = load i32, ptr %t9
  %t2096 = load i32, ptr %t15
  %t2097 = load i32, ptr %t16
  %t2098 = load i32, ptr %t17
  %t2099 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2100 = alloca i32, i32 3
  %t2101 = getelementptr i32, ptr %t2100, i32 0
  store i32 %t2096, ptr %t2101
  %t2102 = getelementptr i32, ptr %t2100, i32 1
  store i32 %t2097, ptr %t2102
  %t2103 = getelementptr i32, ptr %t2100, i32 2
  store i32 %t2098, ptr %t2103
  %t2104 = alloca ptr, i32 3
  %t2105 = getelementptr ptr, ptr %t2104, i32 0
  store ptr %t2101, ptr %t2105
  %t2106 = getelementptr ptr, ptr %t2104, i32 1
  store ptr %t2102, ptr %t2106
  %t2107 = getelementptr ptr, ptr %t2104, i32 2
  store ptr %t2103, ptr %t2107
  %t2108 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2095, ptr %t2099, ptr %t2104, ptr %t2108, i32 3, i32 0)
  br label %L541
L541:
  br label %bb441
bb441:
  store i32 54, ptr %t15
  %t2109 = load i32, ptr %t13
  %t2110 = icmp slt i32 %t2109, 0
  br i1 %t2110, label %L30540, label %arith_if_zero349
arith_if_zero349:
  %t2111 = icmp eq i32 %t2109, 0
  br i1 %t2111, label %L540, label %L30540
L540:
  br label %bb444
bb444:
  %t2112 = alloca i8
  %t2113 = getelementptr i8, ptr %t2112, i32 0
  store i8 32, ptr %t2113
  %t2114 = alloca i32
  store i32 0, ptr %t2114
  br label %str_loop_cond350
str_loop_cond350:
  %t2115 = load i32, ptr %t2114
  %t2116 = icmp slt i32 %t2115, 1
  br i1 %t2116, label %str_loop_body351, label %str_loop_end355
str_loop_body351:
  %t2117 = icmp slt i32 %t2115, 1
  br i1 %t2117, label %str_copy352, label %str_pad353
str_copy352:
  %t2118 = getelementptr i8, ptr %t2112, i32 %t2115
  %t2119 = load i8, ptr %t2118
  %t2120 = getelementptr i8, ptr %t1, i32 %t2115
  store i8 %t2119, ptr %t2120
  br label %str_loop_inc354
str_pad353:
  %t2121 = getelementptr i8, ptr %t1, i32 %t2115
  store i8 32, ptr %t2121
  br label %str_loop_inc354
str_loop_inc354:
  %t2122 = add i32 %t2115, 1
  store i32 %t2122, ptr %t2114
  br label %str_loop_cond350
str_loop_end355:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t2123 = alloca i8
  %t2124 = getelementptr i8, ptr %t2123, i32 0
  store i8 78, ptr %t2124
  %t2125 = alloca i32
  store i32 0, ptr %t2125
  br label %str_loop_cond356
str_loop_cond356:
  %t2126 = load i32, ptr %t2125
  %t2127 = icmp slt i32 %t2126, 1
  br i1 %t2127, label %str_loop_body357, label %str_loop_end361
str_loop_body357:
  %t2128 = icmp slt i32 %t2126, 1
  br i1 %t2128, label %str_copy358, label %str_pad359
str_copy358:
  %t2129 = getelementptr i8, ptr %t2123, i32 %t2126
  %t2130 = load i8, ptr %t2129
  %t2131 = getelementptr i8, ptr %t1, i32 %t2126
  store i8 %t2130, ptr %t2131
  br label %str_loop_inc360
str_pad359:
  %t2132 = getelementptr i8, ptr %t1, i32 %t2126
  store i8 32, ptr %t2132
  br label %str_loop_inc360
str_loop_inc360:
  %t2133 = add i32 %t2126, 1
  store i32 %t2133, ptr %t2125
  br label %str_loop_cond356
str_loop_end361:
  %t2134 = alloca i8
  %t2135 = getelementptr i8, ptr %t2134, i32 0
  store i8 78, ptr %t2135
  %t2136 = call i32 @col6forge_char_compare(ptr %t1, i32 1, ptr %t2134, i32 1)
  %t2137 = icmp eq i32 %t2136, 0
  br i1 %t2137, label %if_then362, label %L40540
if_then362:
  store i32 1, ptr %t16
  br label %L40540
L40540:
  %t2138 = load i32, ptr %t16
  %t2139 = sub i32 %t2138, 1
  %t2140 = icmp slt i32 %t2139, 0
  br i1 %t2140, label %L20540, label %arith_if_zero363
arith_if_zero363:
  %t2141 = icmp eq i32 %t2139, 0
  br i1 %t2141, label %L10540, label %L20540
L30540:
  %t2142 = load i32, ptr %t12
  %t2143 = add i32 %t2142, 1
  store i32 %t2143, ptr %t12
  br label %bb451
bb451:
  %t2144 = load i32, ptr %t9
  %t2145 = load i32, ptr %t15
  %t2146 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2147 = alloca i32, i32 1
  %t2148 = getelementptr i32, ptr %t2147, i32 0
  store i32 %t2145, ptr %t2148
  %t2149 = alloca ptr, i32 1
  %t2150 = getelementptr ptr, ptr %t2149, i32 0
  store ptr %t2148, ptr %t2150
  %t2151 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2144, ptr %t2146, ptr %t2149, ptr %t2151, i32 1, i32 0)
  br label %bb452
bb452:
  %t2152 = load i32, ptr %t13
  %t2153 = icmp slt i32 %t2152, 0
  br i1 %t2153, label %L10540, label %arith_if_zero364
arith_if_zero364:
  %t2154 = icmp eq i32 %t2152, 0
  br i1 %t2154, label %L551, label %L20540
L10540:
  %t2155 = load i32, ptr %t10
  %t2156 = add i32 %t2155, 1
  store i32 %t2156, ptr %t10
  br label %bb454
bb454:
  %t2157 = load i32, ptr %t9
  %t2158 = load i32, ptr %t15
  %t2159 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2160 = alloca i32, i32 1
  %t2161 = getelementptr i32, ptr %t2160, i32 0
  store i32 %t2158, ptr %t2161
  %t2162 = alloca ptr, i32 1
  %t2163 = getelementptr ptr, ptr %t2162, i32 0
  store ptr %t2161, ptr %t2163
  %t2164 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2157, ptr %t2159, ptr %t2162, ptr %t2164, i32 1, i32 0)
  br label %bb455
bb455:
  br label %L551
L20540:
  %t2165 = load i32, ptr %t11
  %t2166 = add i32 %t2165, 1
  store i32 %t2166, ptr %t11
  br label %bb457
bb457:
  %t2167 = load i32, ptr %t9
  %t2168 = load i32, ptr %t15
  %t2169 = load i32, ptr %t16
  %t2170 = load i32, ptr %t17
  %t2171 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2172 = alloca i32, i32 3
  %t2173 = getelementptr i32, ptr %t2172, i32 0
  store i32 %t2168, ptr %t2173
  %t2174 = getelementptr i32, ptr %t2172, i32 1
  store i32 %t2169, ptr %t2174
  %t2175 = getelementptr i32, ptr %t2172, i32 2
  store i32 %t2170, ptr %t2175
  %t2176 = alloca ptr, i32 3
  %t2177 = getelementptr ptr, ptr %t2176, i32 0
  store ptr %t2173, ptr %t2177
  %t2178 = getelementptr ptr, ptr %t2176, i32 1
  store ptr %t2174, ptr %t2178
  %t2179 = getelementptr ptr, ptr %t2176, i32 2
  store ptr %t2175, ptr %t2179
  %t2180 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2167, ptr %t2171, ptr %t2176, ptr %t2180, i32 3, i32 0)
  br label %L551
L551:
  br label %bb459
bb459:
  store i32 55, ptr %t15
  %t2181 = load i32, ptr %t13
  %t2182 = icmp slt i32 %t2181, 0
  br i1 %t2182, label %L30550, label %arith_if_zero365
arith_if_zero365:
  %t2183 = icmp eq i32 %t2181, 0
  br i1 %t2183, label %L550, label %L30550
L550:
  br label %bb462
bb462:
  %t2184 = alloca i8, i32 2
  %t2185 = getelementptr i8, ptr %t2184, i32 0
  store i8 32, ptr %t2185
  %t2186 = getelementptr i8, ptr %t2184, i32 1
  store i8 32, ptr %t2186
  %t2187 = alloca i32
  store i32 0, ptr %t2187
  br label %str_loop_cond366
str_loop_cond366:
  %t2188 = load i32, ptr %t2187
  %t2189 = icmp slt i32 %t2188, 2
  br i1 %t2189, label %str_loop_body367, label %str_loop_end371
str_loop_body367:
  %t2190 = icmp slt i32 %t2188, 2
  br i1 %t2190, label %str_copy368, label %str_pad369
str_copy368:
  %t2191 = getelementptr i8, ptr %t2184, i32 %t2188
  %t2192 = load i8, ptr %t2191
  %t2193 = getelementptr i8, ptr %t7, i32 %t2188
  store i8 %t2192, ptr %t2193
  br label %str_loop_inc370
str_pad369:
  %t2194 = getelementptr i8, ptr %t7, i32 %t2188
  store i8 32, ptr %t2194
  br label %str_loop_inc370
str_loop_inc370:
  %t2195 = add i32 %t2188, 1
  store i32 %t2195, ptr %t2187
  br label %str_loop_cond366
str_loop_end371:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t2196 = alloca i8, i32 2
  %t2197 = getelementptr i8, ptr %t2196, i32 0
  store i8 47, ptr %t2197
  %t2198 = getelementptr i8, ptr %t2196, i32 1
  store i8 43, ptr %t2198
  %t2199 = alloca i32
  store i32 0, ptr %t2199
  br label %str_loop_cond372
str_loop_cond372:
  %t2200 = load i32, ptr %t2199
  %t2201 = icmp slt i32 %t2200, 2
  br i1 %t2201, label %str_loop_body373, label %str_loop_end377
str_loop_body373:
  %t2202 = icmp slt i32 %t2200, 2
  br i1 %t2202, label %str_copy374, label %str_pad375
str_copy374:
  %t2203 = getelementptr i8, ptr %t2196, i32 %t2200
  %t2204 = load i8, ptr %t2203
  %t2205 = getelementptr i8, ptr %t5, i32 %t2200
  store i8 %t2204, ptr %t2205
  br label %str_loop_inc376
str_pad375:
  %t2206 = getelementptr i8, ptr %t5, i32 %t2200
  store i8 32, ptr %t2206
  br label %str_loop_inc376
str_loop_inc376:
  %t2207 = add i32 %t2200, 1
  store i32 %t2207, ptr %t2199
  br label %str_loop_cond372
str_loop_end377:
  %t2208 = alloca i32
  store i32 0, ptr %t2208
  br label %str_loop_cond378
str_loop_cond378:
  %t2209 = load i32, ptr %t2208
  %t2210 = icmp slt i32 %t2209, 2
  br i1 %t2210, label %str_loop_body379, label %str_loop_end383
str_loop_body379:
  %t2211 = icmp slt i32 %t2209, 2
  br i1 %t2211, label %str_copy380, label %str_pad381
str_copy380:
  %t2212 = getelementptr i8, ptr %t5, i32 %t2209
  %t2213 = load i8, ptr %t2212
  %t2214 = getelementptr i8, ptr %t7, i32 %t2209
  store i8 %t2213, ptr %t2214
  br label %str_loop_inc382
str_pad381:
  %t2215 = getelementptr i8, ptr %t7, i32 %t2209
  store i8 32, ptr %t2215
  br label %str_loop_inc382
str_loop_inc382:
  %t2216 = add i32 %t2209, 1
  store i32 %t2216, ptr %t2208
  br label %str_loop_cond378
str_loop_end383:
  %t2217 = alloca i8, i32 2
  %t2218 = getelementptr i8, ptr %t2217, i32 0
  store i8 47, ptr %t2218
  %t2219 = getelementptr i8, ptr %t2217, i32 1
  store i8 43, ptr %t2219
  %t2220 = call i32 @col6forge_char_compare(ptr %t7, i32 2, ptr %t2217, i32 2)
  %t2221 = icmp eq i32 %t2220, 0
  br i1 %t2221, label %if_then384, label %L40550
if_then384:
  store i32 1, ptr %t16
  br label %L40550
L40550:
  %t2222 = load i32, ptr %t16
  %t2223 = sub i32 %t2222, 1
  %t2224 = icmp slt i32 %t2223, 0
  br i1 %t2224, label %L20550, label %arith_if_zero385
arith_if_zero385:
  %t2225 = icmp eq i32 %t2223, 0
  br i1 %t2225, label %L10550, label %L20550
L30550:
  %t2226 = load i32, ptr %t12
  %t2227 = add i32 %t2226, 1
  store i32 %t2227, ptr %t12
  br label %bb470
bb470:
  %t2228 = load i32, ptr %t9
  %t2229 = load i32, ptr %t15
  %t2230 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2231 = alloca i32, i32 1
  %t2232 = getelementptr i32, ptr %t2231, i32 0
  store i32 %t2229, ptr %t2232
  %t2233 = alloca ptr, i32 1
  %t2234 = getelementptr ptr, ptr %t2233, i32 0
  store ptr %t2232, ptr %t2234
  %t2235 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2228, ptr %t2230, ptr %t2233, ptr %t2235, i32 1, i32 0)
  br label %bb471
bb471:
  %t2236 = load i32, ptr %t13
  %t2237 = icmp slt i32 %t2236, 0
  br i1 %t2237, label %L10550, label %arith_if_zero386
arith_if_zero386:
  %t2238 = icmp eq i32 %t2236, 0
  br i1 %t2238, label %L561, label %L20550
L10550:
  %t2239 = load i32, ptr %t10
  %t2240 = add i32 %t2239, 1
  store i32 %t2240, ptr %t10
  br label %bb473
bb473:
  %t2241 = load i32, ptr %t9
  %t2242 = load i32, ptr %t15
  %t2243 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2244 = alloca i32, i32 1
  %t2245 = getelementptr i32, ptr %t2244, i32 0
  store i32 %t2242, ptr %t2245
  %t2246 = alloca ptr, i32 1
  %t2247 = getelementptr ptr, ptr %t2246, i32 0
  store ptr %t2245, ptr %t2247
  %t2248 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2241, ptr %t2243, ptr %t2246, ptr %t2248, i32 1, i32 0)
  br label %bb474
bb474:
  br label %L561
L20550:
  %t2249 = load i32, ptr %t11
  %t2250 = add i32 %t2249, 1
  store i32 %t2250, ptr %t11
  br label %bb476
bb476:
  %t2251 = load i32, ptr %t9
  %t2252 = load i32, ptr %t15
  %t2253 = load i32, ptr %t16
  %t2254 = load i32, ptr %t17
  %t2255 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2256 = alloca i32, i32 3
  %t2257 = getelementptr i32, ptr %t2256, i32 0
  store i32 %t2252, ptr %t2257
  %t2258 = getelementptr i32, ptr %t2256, i32 1
  store i32 %t2253, ptr %t2258
  %t2259 = getelementptr i32, ptr %t2256, i32 2
  store i32 %t2254, ptr %t2259
  %t2260 = alloca ptr, i32 3
  %t2261 = getelementptr ptr, ptr %t2260, i32 0
  store ptr %t2257, ptr %t2261
  %t2262 = getelementptr ptr, ptr %t2260, i32 1
  store ptr %t2258, ptr %t2262
  %t2263 = getelementptr ptr, ptr %t2260, i32 2
  store ptr %t2259, ptr %t2263
  %t2264 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2251, ptr %t2255, ptr %t2260, ptr %t2264, i32 3, i32 0)
  br label %L561
L561:
  br label %bb478
bb478:
  store i32 56, ptr %t15
  %t2265 = load i32, ptr %t13
  %t2266 = icmp slt i32 %t2265, 0
  br i1 %t2266, label %L30560, label %arith_if_zero387
arith_if_zero387:
  %t2267 = icmp eq i32 %t2265, 0
  br i1 %t2267, label %L560, label %L30560
L560:
  br label %bb481
bb481:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t2268 = alloca i8, i32 2
  %t2269 = getelementptr i8, ptr %t2268, i32 0
  store i8 32, ptr %t2269
  %t2270 = getelementptr i8, ptr %t2268, i32 1
  store i8 32, ptr %t2270
  %t2271 = alloca i32
  store i32 0, ptr %t2271
  br label %str_loop_cond388
str_loop_cond388:
  %t2272 = load i32, ptr %t2271
  %t2273 = icmp slt i32 %t2272, 2
  br i1 %t2273, label %str_loop_body389, label %str_loop_end393
str_loop_body389:
  %t2274 = icmp slt i32 %t2272, 2
  br i1 %t2274, label %str_copy390, label %str_pad391
str_copy390:
  %t2275 = getelementptr i8, ptr %t2268, i32 %t2272
  %t2276 = load i8, ptr %t2275
  %t2277 = getelementptr i8, ptr %t7, i32 %t2272
  store i8 %t2276, ptr %t2277
  br label %str_loop_inc392
str_pad391:
  %t2278 = getelementptr i8, ptr %t7, i32 %t2272
  store i8 32, ptr %t2278
  br label %str_loop_inc392
str_loop_inc392:
  %t2279 = add i32 %t2272, 1
  store i32 %t2279, ptr %t2271
  br label %str_loop_cond388
str_loop_end393:
  %t2280 = sext i32 1 to i64
  %t2281 = sub i64 %t2280, 1
  %t2282 = mul i64 %t2281, 1
  %t2283 = add i64 0, %t2282
  %t2284 = mul i64 %t2283, 2
  %t2285 = getelementptr i8, ptr %t4, i64 %t2284
  %t2286 = alloca i8, i32 2
  %t2287 = getelementptr i8, ptr %t2286, i32 0
  store i8 66, ptr %t2287
  %t2288 = getelementptr i8, ptr %t2286, i32 1
  store i8 67, ptr %t2288
  %t2289 = alloca i32
  store i32 0, ptr %t2289
  br label %str_loop_cond394
str_loop_cond394:
  %t2290 = load i32, ptr %t2289
  %t2291 = icmp slt i32 %t2290, 2
  br i1 %t2291, label %str_loop_body395, label %str_loop_end399
str_loop_body395:
  %t2292 = icmp slt i32 %t2290, 2
  br i1 %t2292, label %str_copy396, label %str_pad397
str_copy396:
  %t2293 = getelementptr i8, ptr %t2286, i32 %t2290
  %t2294 = load i8, ptr %t2293
  %t2295 = getelementptr i8, ptr %t2285, i32 %t2290
  store i8 %t2294, ptr %t2295
  br label %str_loop_inc398
str_pad397:
  %t2296 = getelementptr i8, ptr %t2285, i32 %t2290
  store i8 32, ptr %t2296
  br label %str_loop_inc398
str_loop_inc398:
  %t2297 = add i32 %t2290, 1
  store i32 %t2297, ptr %t2289
  br label %str_loop_cond394
str_loop_end399:
  %t2298 = sext i32 1 to i64
  %t2299 = sub i64 %t2298, 1
  %t2300 = mul i64 %t2299, 1
  %t2301 = add i64 0, %t2300
  %t2302 = mul i64 %t2301, 2
  %t2303 = getelementptr i8, ptr %t4, i64 %t2302
  %t2304 = alloca i32
  store i32 0, ptr %t2304
  br label %str_loop_cond400
str_loop_cond400:
  %t2305 = load i32, ptr %t2304
  %t2306 = icmp slt i32 %t2305, 2
  br i1 %t2306, label %str_loop_body401, label %str_loop_end405
str_loop_body401:
  %t2307 = icmp slt i32 %t2305, 2
  br i1 %t2307, label %str_copy402, label %str_pad403
str_copy402:
  %t2308 = getelementptr i8, ptr %t2303, i32 %t2305
  %t2309 = load i8, ptr %t2308
  %t2310 = getelementptr i8, ptr %t7, i32 %t2305
  store i8 %t2309, ptr %t2310
  br label %str_loop_inc404
str_pad403:
  %t2311 = getelementptr i8, ptr %t7, i32 %t2305
  store i8 32, ptr %t2311
  br label %str_loop_inc404
str_loop_inc404:
  %t2312 = add i32 %t2305, 1
  store i32 %t2312, ptr %t2304
  br label %str_loop_cond400
str_loop_end405:
  %t2313 = alloca i8, i32 2
  %t2314 = getelementptr i8, ptr %t2313, i32 0
  store i8 66, ptr %t2314
  %t2315 = getelementptr i8, ptr %t2313, i32 1
  store i8 67, ptr %t2315
  %t2316 = call i32 @col6forge_char_compare(ptr %t7, i32 2, ptr %t2313, i32 2)
  %t2317 = icmp eq i32 %t2316, 0
  br i1 %t2317, label %if_then406, label %L40560
if_then406:
  store i32 1, ptr %t16
  br label %L40560
L40560:
  %t2318 = load i32, ptr %t16
  %t2319 = sub i32 %t2318, 1
  %t2320 = icmp slt i32 %t2319, 0
  br i1 %t2320, label %L20560, label %arith_if_zero407
arith_if_zero407:
  %t2321 = icmp eq i32 %t2319, 0
  br i1 %t2321, label %L10560, label %L20560
L30560:
  %t2322 = load i32, ptr %t12
  %t2323 = add i32 %t2322, 1
  store i32 %t2323, ptr %t12
  br label %bb489
bb489:
  %t2324 = load i32, ptr %t9
  %t2325 = load i32, ptr %t15
  %t2326 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2327 = alloca i32, i32 1
  %t2328 = getelementptr i32, ptr %t2327, i32 0
  store i32 %t2325, ptr %t2328
  %t2329 = alloca ptr, i32 1
  %t2330 = getelementptr ptr, ptr %t2329, i32 0
  store ptr %t2328, ptr %t2330
  %t2331 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2324, ptr %t2326, ptr %t2329, ptr %t2331, i32 1, i32 0)
  br label %bb490
bb490:
  %t2332 = load i32, ptr %t13
  %t2333 = icmp slt i32 %t2332, 0
  br i1 %t2333, label %L10560, label %arith_if_zero408
arith_if_zero408:
  %t2334 = icmp eq i32 %t2332, 0
  br i1 %t2334, label %L571, label %L20560
L10560:
  %t2335 = load i32, ptr %t10
  %t2336 = add i32 %t2335, 1
  store i32 %t2336, ptr %t10
  br label %bb492
bb492:
  %t2337 = load i32, ptr %t9
  %t2338 = load i32, ptr %t15
  %t2339 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2340 = alloca i32, i32 1
  %t2341 = getelementptr i32, ptr %t2340, i32 0
  store i32 %t2338, ptr %t2341
  %t2342 = alloca ptr, i32 1
  %t2343 = getelementptr ptr, ptr %t2342, i32 0
  store ptr %t2341, ptr %t2343
  %t2344 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2337, ptr %t2339, ptr %t2342, ptr %t2344, i32 1, i32 0)
  br label %bb493
bb493:
  br label %L571
L20560:
  %t2345 = load i32, ptr %t11
  %t2346 = add i32 %t2345, 1
  store i32 %t2346, ptr %t11
  br label %bb495
bb495:
  %t2347 = load i32, ptr %t9
  %t2348 = load i32, ptr %t15
  %t2349 = load i32, ptr %t16
  %t2350 = load i32, ptr %t17
  %t2351 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2352 = alloca i32, i32 3
  %t2353 = getelementptr i32, ptr %t2352, i32 0
  store i32 %t2348, ptr %t2353
  %t2354 = getelementptr i32, ptr %t2352, i32 1
  store i32 %t2349, ptr %t2354
  %t2355 = getelementptr i32, ptr %t2352, i32 2
  store i32 %t2350, ptr %t2355
  %t2356 = alloca ptr, i32 3
  %t2357 = getelementptr ptr, ptr %t2356, i32 0
  store ptr %t2353, ptr %t2357
  %t2358 = getelementptr ptr, ptr %t2356, i32 1
  store ptr %t2354, ptr %t2358
  %t2359 = getelementptr ptr, ptr %t2356, i32 2
  store ptr %t2355, ptr %t2359
  %t2360 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2347, ptr %t2351, ptr %t2356, ptr %t2360, i32 3, i32 0)
  br label %L571
L571:
  br label %bb497
bb497:
  store i32 57, ptr %t15
  %t2361 = load i32, ptr %t13
  %t2362 = icmp slt i32 %t2361, 0
  br i1 %t2362, label %L30570, label %arith_if_zero409
arith_if_zero409:
  %t2363 = icmp eq i32 %t2361, 0
  br i1 %t2363, label %L570, label %L30570
L570:
  br label %bb500
bb500:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t2364 = alloca i8, i32 2
  %t2365 = getelementptr i8, ptr %t2364, i32 0
  store i8 32, ptr %t2365
  %t2366 = getelementptr i8, ptr %t2364, i32 1
  store i8 32, ptr %t2366
  %t2367 = alloca i32
  store i32 0, ptr %t2367
  br label %str_loop_cond410
str_loop_cond410:
  %t2368 = load i32, ptr %t2367
  %t2369 = icmp slt i32 %t2368, 2
  br i1 %t2369, label %str_loop_body411, label %str_loop_end415
str_loop_body411:
  %t2370 = icmp slt i32 %t2368, 2
  br i1 %t2370, label %str_copy412, label %str_pad413
str_copy412:
  %t2371 = getelementptr i8, ptr %t2364, i32 %t2368
  %t2372 = load i8, ptr %t2371
  %t2373 = getelementptr i8, ptr %t7, i32 %t2368
  store i8 %t2372, ptr %t2373
  br label %str_loop_inc414
str_pad413:
  %t2374 = getelementptr i8, ptr %t7, i32 %t2368
  store i8 32, ptr %t2374
  br label %str_loop_inc414
str_loop_inc414:
  %t2375 = add i32 %t2368, 1
  store i32 %t2375, ptr %t2367
  br label %str_loop_cond410
str_loop_end415:
  %t2376 = sext i32 3 to i64
  %t2377 = sub i64 %t2376, 1
  %t2378 = mul i64 %t2377, 1
  %t2379 = add i64 0, %t2378
  %t2380 = mul i64 %t2379, 2
  %t2381 = getelementptr i8, ptr %t4, i64 %t2380
  %t2382 = alloca i8, i32 2
  %t2383 = getelementptr i8, ptr %t2382, i32 0
  store i8 66, ptr %t2383
  %t2384 = getelementptr i8, ptr %t2382, i32 1
  store i8 67, ptr %t2384
  %t2385 = alloca i32
  store i32 0, ptr %t2385
  br label %str_loop_cond416
str_loop_cond416:
  %t2386 = load i32, ptr %t2385
  %t2387 = icmp slt i32 %t2386, 2
  br i1 %t2387, label %str_loop_body417, label %str_loop_end421
str_loop_body417:
  %t2388 = icmp slt i32 %t2386, 2
  br i1 %t2388, label %str_copy418, label %str_pad419
str_copy418:
  %t2389 = getelementptr i8, ptr %t2382, i32 %t2386
  %t2390 = load i8, ptr %t2389
  %t2391 = getelementptr i8, ptr %t2381, i32 %t2386
  store i8 %t2390, ptr %t2391
  br label %str_loop_inc420
str_pad419:
  %t2392 = getelementptr i8, ptr %t2381, i32 %t2386
  store i8 32, ptr %t2392
  br label %str_loop_inc420
str_loop_inc420:
  %t2393 = add i32 %t2386, 1
  store i32 %t2393, ptr %t2385
  br label %str_loop_cond416
str_loop_end421:
  %t2394 = sext i32 3 to i64
  %t2395 = sub i64 %t2394, 1
  %t2396 = mul i64 %t2395, 1
  %t2397 = add i64 0, %t2396
  %t2398 = mul i64 %t2397, 2
  %t2399 = getelementptr i8, ptr %t4, i64 %t2398
  %t2400 = alloca i32
  store i32 0, ptr %t2400
  br label %str_loop_cond422
str_loop_cond422:
  %t2401 = load i32, ptr %t2400
  %t2402 = icmp slt i32 %t2401, 2
  br i1 %t2402, label %str_loop_body423, label %str_loop_end427
str_loop_body423:
  %t2403 = icmp slt i32 %t2401, 2
  br i1 %t2403, label %str_copy424, label %str_pad425
str_copy424:
  %t2404 = getelementptr i8, ptr %t2399, i32 %t2401
  %t2405 = load i8, ptr %t2404
  %t2406 = getelementptr i8, ptr %t7, i32 %t2401
  store i8 %t2405, ptr %t2406
  br label %str_loop_inc426
str_pad425:
  %t2407 = getelementptr i8, ptr %t7, i32 %t2401
  store i8 32, ptr %t2407
  br label %str_loop_inc426
str_loop_inc426:
  %t2408 = add i32 %t2401, 1
  store i32 %t2408, ptr %t2400
  br label %str_loop_cond422
str_loop_end427:
  %t2409 = alloca i8, i32 2
  %t2410 = getelementptr i8, ptr %t2409, i32 0
  store i8 66, ptr %t2410
  %t2411 = getelementptr i8, ptr %t2409, i32 1
  store i8 67, ptr %t2411
  %t2412 = call i32 @col6forge_char_compare(ptr %t7, i32 2, ptr %t2409, i32 2)
  %t2413 = icmp eq i32 %t2412, 0
  br i1 %t2413, label %if_then428, label %L40570
if_then428:
  store i32 1, ptr %t16
  br label %L40570
L40570:
  %t2414 = load i32, ptr %t16
  %t2415 = sub i32 %t2414, 1
  %t2416 = icmp slt i32 %t2415, 0
  br i1 %t2416, label %L20570, label %arith_if_zero429
arith_if_zero429:
  %t2417 = icmp eq i32 %t2415, 0
  br i1 %t2417, label %L10570, label %L20570
L30570:
  %t2418 = load i32, ptr %t12
  %t2419 = add i32 %t2418, 1
  store i32 %t2419, ptr %t12
  br label %bb508
bb508:
  %t2420 = load i32, ptr %t9
  %t2421 = load i32, ptr %t15
  %t2422 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2423 = alloca i32, i32 1
  %t2424 = getelementptr i32, ptr %t2423, i32 0
  store i32 %t2421, ptr %t2424
  %t2425 = alloca ptr, i32 1
  %t2426 = getelementptr ptr, ptr %t2425, i32 0
  store ptr %t2424, ptr %t2426
  %t2427 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2420, ptr %t2422, ptr %t2425, ptr %t2427, i32 1, i32 0)
  br label %bb509
bb509:
  %t2428 = load i32, ptr %t13
  %t2429 = icmp slt i32 %t2428, 0
  br i1 %t2429, label %L10570, label %arith_if_zero430
arith_if_zero430:
  %t2430 = icmp eq i32 %t2428, 0
  br i1 %t2430, label %L581, label %L20570
L10570:
  %t2431 = load i32, ptr %t10
  %t2432 = add i32 %t2431, 1
  store i32 %t2432, ptr %t10
  br label %bb511
bb511:
  %t2433 = load i32, ptr %t9
  %t2434 = load i32, ptr %t15
  %t2435 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2436 = alloca i32, i32 1
  %t2437 = getelementptr i32, ptr %t2436, i32 0
  store i32 %t2434, ptr %t2437
  %t2438 = alloca ptr, i32 1
  %t2439 = getelementptr ptr, ptr %t2438, i32 0
  store ptr %t2437, ptr %t2439
  %t2440 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2433, ptr %t2435, ptr %t2438, ptr %t2440, i32 1, i32 0)
  br label %bb512
bb512:
  br label %L581
L20570:
  %t2441 = load i32, ptr %t11
  %t2442 = add i32 %t2441, 1
  store i32 %t2442, ptr %t11
  br label %bb514
bb514:
  %t2443 = load i32, ptr %t9
  %t2444 = load i32, ptr %t15
  %t2445 = load i32, ptr %t16
  %t2446 = load i32, ptr %t17
  %t2447 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2448 = alloca i32, i32 3
  %t2449 = getelementptr i32, ptr %t2448, i32 0
  store i32 %t2444, ptr %t2449
  %t2450 = getelementptr i32, ptr %t2448, i32 1
  store i32 %t2445, ptr %t2450
  %t2451 = getelementptr i32, ptr %t2448, i32 2
  store i32 %t2446, ptr %t2451
  %t2452 = alloca ptr, i32 3
  %t2453 = getelementptr ptr, ptr %t2452, i32 0
  store ptr %t2449, ptr %t2453
  %t2454 = getelementptr ptr, ptr %t2452, i32 1
  store ptr %t2450, ptr %t2454
  %t2455 = getelementptr ptr, ptr %t2452, i32 2
  store ptr %t2451, ptr %t2455
  %t2456 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2443, ptr %t2447, ptr %t2452, ptr %t2456, i32 3, i32 0)
  br label %L581
L581:
  br label %bb516
bb516:
  store i32 58, ptr %t15
  %t2457 = load i32, ptr %t13
  %t2458 = icmp slt i32 %t2457, 0
  br i1 %t2458, label %L30580, label %arith_if_zero431
arith_if_zero431:
  %t2459 = icmp eq i32 %t2457, 0
  br i1 %t2459, label %L580, label %L30580
L580:
  br label %bb519
bb519:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t2460 = alloca i8
  %t2461 = getelementptr i8, ptr %t2460, i32 0
  store i8 54, ptr %t2461
  %t2462 = alloca i32
  store i32 0, ptr %t2462
  br label %str_loop_cond432
str_loop_cond432:
  %t2463 = load i32, ptr %t2462
  %t2464 = icmp slt i32 %t2463, 1
  br i1 %t2464, label %str_loop_body433, label %str_loop_end437
str_loop_body433:
  %t2465 = icmp slt i32 %t2463, 1
  br i1 %t2465, label %str_copy434, label %str_pad435
str_copy434:
  %t2466 = getelementptr i8, ptr %t2460, i32 %t2463
  %t2467 = load i8, ptr %t2466
  %t2468 = getelementptr i8, ptr %t1, i32 %t2463
  store i8 %t2467, ptr %t2468
  br label %str_loop_inc436
str_pad435:
  %t2469 = getelementptr i8, ptr %t1, i32 %t2463
  store i8 32, ptr %t2469
  br label %str_loop_inc436
str_loop_inc436:
  %t2470 = add i32 %t2463, 1
  store i32 %t2470, ptr %t2462
  br label %str_loop_cond432
str_loop_end437:
  %t2471 = alloca i8
  %t2472 = getelementptr i8, ptr %t2471, i32 0
  store i8 57, ptr %t2472
  %t2473 = call i32 @col6forge_char_compare(ptr %t2471, i32 1, ptr %t1, i32 1)
  %t2474 = icmp ne i32 %t2473, 0
  br i1 %t2474, label %if_then438, label %L40580
if_then438:
  store i32 1, ptr %t16
  br label %L40580
L40580:
  %t2475 = load i32, ptr %t16
  %t2476 = sub i32 %t2475, 1
  %t2477 = icmp slt i32 %t2476, 0
  br i1 %t2477, label %L20580, label %arith_if_zero439
arith_if_zero439:
  %t2478 = icmp eq i32 %t2476, 0
  br i1 %t2478, label %L10580, label %L20580
L30580:
  %t2479 = load i32, ptr %t12
  %t2480 = add i32 %t2479, 1
  store i32 %t2480, ptr %t12
  br label %bb525
bb525:
  %t2481 = load i32, ptr %t9
  %t2482 = load i32, ptr %t15
  %t2483 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2484 = alloca i32, i32 1
  %t2485 = getelementptr i32, ptr %t2484, i32 0
  store i32 %t2482, ptr %t2485
  %t2486 = alloca ptr, i32 1
  %t2487 = getelementptr ptr, ptr %t2486, i32 0
  store ptr %t2485, ptr %t2487
  %t2488 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2481, ptr %t2483, ptr %t2486, ptr %t2488, i32 1, i32 0)
  br label %bb526
bb526:
  %t2489 = load i32, ptr %t13
  %t2490 = icmp slt i32 %t2489, 0
  br i1 %t2490, label %L10580, label %arith_if_zero440
arith_if_zero440:
  %t2491 = icmp eq i32 %t2489, 0
  br i1 %t2491, label %L591, label %L20580
L10580:
  %t2492 = load i32, ptr %t10
  %t2493 = add i32 %t2492, 1
  store i32 %t2493, ptr %t10
  br label %bb528
bb528:
  %t2494 = load i32, ptr %t9
  %t2495 = load i32, ptr %t15
  %t2496 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2497 = alloca i32, i32 1
  %t2498 = getelementptr i32, ptr %t2497, i32 0
  store i32 %t2495, ptr %t2498
  %t2499 = alloca ptr, i32 1
  %t2500 = getelementptr ptr, ptr %t2499, i32 0
  store ptr %t2498, ptr %t2500
  %t2501 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2494, ptr %t2496, ptr %t2499, ptr %t2501, i32 1, i32 0)
  br label %bb529
bb529:
  br label %L591
L20580:
  %t2502 = load i32, ptr %t11
  %t2503 = add i32 %t2502, 1
  store i32 %t2503, ptr %t11
  br label %bb531
bb531:
  %t2504 = load i32, ptr %t9
  %t2505 = load i32, ptr %t15
  %t2506 = load i32, ptr %t16
  %t2507 = load i32, ptr %t17
  %t2508 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2509 = alloca i32, i32 3
  %t2510 = getelementptr i32, ptr %t2509, i32 0
  store i32 %t2505, ptr %t2510
  %t2511 = getelementptr i32, ptr %t2509, i32 1
  store i32 %t2506, ptr %t2511
  %t2512 = getelementptr i32, ptr %t2509, i32 2
  store i32 %t2507, ptr %t2512
  %t2513 = alloca ptr, i32 3
  %t2514 = getelementptr ptr, ptr %t2513, i32 0
  store ptr %t2510, ptr %t2514
  %t2515 = getelementptr ptr, ptr %t2513, i32 1
  store ptr %t2511, ptr %t2515
  %t2516 = getelementptr ptr, ptr %t2513, i32 2
  store ptr %t2512, ptr %t2516
  %t2517 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2504, ptr %t2508, ptr %t2513, ptr %t2517, i32 3, i32 0)
  br label %L591
L591:
  br label %bb533
bb533:
  store i32 59, ptr %t15
  %t2518 = load i32, ptr %t13
  %t2519 = icmp slt i32 %t2518, 0
  br i1 %t2519, label %L30590, label %arith_if_zero441
arith_if_zero441:
  %t2520 = icmp eq i32 %t2518, 0
  br i1 %t2520, label %L590, label %L30590
L590:
  br label %bb536
bb536:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t2521 = alloca i8, i32 2
  %t2522 = getelementptr i8, ptr %t2521, i32 0
  store i8 68, ptr %t2522
  %t2523 = getelementptr i8, ptr %t2521, i32 1
  store i8 69, ptr %t2523
  %t2524 = alloca i32
  store i32 0, ptr %t2524
  br label %str_loop_cond442
str_loop_cond442:
  %t2525 = load i32, ptr %t2524
  %t2526 = icmp slt i32 %t2525, 2
  br i1 %t2526, label %str_loop_body443, label %str_loop_end447
str_loop_body443:
  %t2527 = icmp slt i32 %t2525, 2
  br i1 %t2527, label %str_copy444, label %str_pad445
str_copy444:
  %t2528 = getelementptr i8, ptr %t2521, i32 %t2525
  %t2529 = load i8, ptr %t2528
  %t2530 = getelementptr i8, ptr %t5, i32 %t2525
  store i8 %t2529, ptr %t2530
  br label %str_loop_inc446
str_pad445:
  %t2531 = getelementptr i8, ptr %t5, i32 %t2525
  store i8 32, ptr %t2531
  br label %str_loop_inc446
str_loop_inc446:
  %t2532 = add i32 %t2525, 1
  store i32 %t2532, ptr %t2524
  br label %str_loop_cond442
str_loop_end447:
  %t2533 = sext i32 5 to i64
  %t2534 = sub i64 %t2533, 1
  %t2535 = mul i64 %t2534, 1
  %t2536 = add i64 0, %t2535
  %t2537 = mul i64 %t2536, 2
  %t2538 = getelementptr i8, ptr %t4, i64 %t2537
  %t2539 = alloca i8, i32 2
  %t2540 = getelementptr i8, ptr %t2539, i32 0
  store i8 68, ptr %t2540
  %t2541 = getelementptr i8, ptr %t2539, i32 1
  store i8 69, ptr %t2541
  %t2542 = alloca i32
  store i32 0, ptr %t2542
  br label %str_loop_cond448
str_loop_cond448:
  %t2543 = load i32, ptr %t2542
  %t2544 = icmp slt i32 %t2543, 2
  br i1 %t2544, label %str_loop_body449, label %str_loop_end453
str_loop_body449:
  %t2545 = icmp slt i32 %t2543, 2
  br i1 %t2545, label %str_copy450, label %str_pad451
str_copy450:
  %t2546 = getelementptr i8, ptr %t2539, i32 %t2543
  %t2547 = load i8, ptr %t2546
  %t2548 = getelementptr i8, ptr %t2538, i32 %t2543
  store i8 %t2547, ptr %t2548
  br label %str_loop_inc452
str_pad451:
  %t2549 = getelementptr i8, ptr %t2538, i32 %t2543
  store i8 32, ptr %t2549
  br label %str_loop_inc452
str_loop_inc452:
  %t2550 = add i32 %t2543, 1
  store i32 %t2550, ptr %t2542
  br label %str_loop_cond448
str_loop_end453:
  %t2551 = sext i32 5 to i64
  %t2552 = sub i64 %t2551, 1
  %t2553 = mul i64 %t2552, 1
  %t2554 = add i64 0, %t2553
  %t2555 = mul i64 %t2554, 2
  %t2556 = getelementptr i8, ptr %t4, i64 %t2555
  %t2557 = call i32 @col6forge_char_compare(ptr %t5, i32 2, ptr %t2556, i32 2)
  %t2558 = icmp sge i32 %t2557, 0
  br i1 %t2558, label %if_then454, label %L40590
if_then454:
  store i32 1, ptr %t16
  br label %L40590
L40590:
  %t2559 = load i32, ptr %t16
  %t2560 = sub i32 %t2559, 1
  %t2561 = icmp slt i32 %t2560, 0
  br i1 %t2561, label %L20590, label %arith_if_zero455
arith_if_zero455:
  %t2562 = icmp eq i32 %t2560, 0
  br i1 %t2562, label %L10590, label %L20590
L30590:
  %t2563 = load i32, ptr %t12
  %t2564 = add i32 %t2563, 1
  store i32 %t2564, ptr %t12
  br label %bb543
bb543:
  %t2565 = load i32, ptr %t9
  %t2566 = load i32, ptr %t15
  %t2567 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2568 = alloca i32, i32 1
  %t2569 = getelementptr i32, ptr %t2568, i32 0
  store i32 %t2566, ptr %t2569
  %t2570 = alloca ptr, i32 1
  %t2571 = getelementptr ptr, ptr %t2570, i32 0
  store ptr %t2569, ptr %t2571
  %t2572 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2565, ptr %t2567, ptr %t2570, ptr %t2572, i32 1, i32 0)
  br label %bb544
bb544:
  %t2573 = load i32, ptr %t13
  %t2574 = icmp slt i32 %t2573, 0
  br i1 %t2574, label %L10590, label %arith_if_zero456
arith_if_zero456:
  %t2575 = icmp eq i32 %t2573, 0
  br i1 %t2575, label %L601, label %L20590
L10590:
  %t2576 = load i32, ptr %t10
  %t2577 = add i32 %t2576, 1
  store i32 %t2577, ptr %t10
  br label %bb546
bb546:
  %t2578 = load i32, ptr %t9
  %t2579 = load i32, ptr %t15
  %t2580 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2581 = alloca i32, i32 1
  %t2582 = getelementptr i32, ptr %t2581, i32 0
  store i32 %t2579, ptr %t2582
  %t2583 = alloca ptr, i32 1
  %t2584 = getelementptr ptr, ptr %t2583, i32 0
  store ptr %t2582, ptr %t2584
  %t2585 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2578, ptr %t2580, ptr %t2583, ptr %t2585, i32 1, i32 0)
  br label %bb547
bb547:
  br label %L601
L20590:
  %t2586 = load i32, ptr %t11
  %t2587 = add i32 %t2586, 1
  store i32 %t2587, ptr %t11
  br label %bb549
bb549:
  %t2588 = load i32, ptr %t9
  %t2589 = load i32, ptr %t15
  %t2590 = load i32, ptr %t16
  %t2591 = load i32, ptr %t17
  %t2592 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2593 = alloca i32, i32 3
  %t2594 = getelementptr i32, ptr %t2593, i32 0
  store i32 %t2589, ptr %t2594
  %t2595 = getelementptr i32, ptr %t2593, i32 1
  store i32 %t2590, ptr %t2595
  %t2596 = getelementptr i32, ptr %t2593, i32 2
  store i32 %t2591, ptr %t2596
  %t2597 = alloca ptr, i32 3
  %t2598 = getelementptr ptr, ptr %t2597, i32 0
  store ptr %t2594, ptr %t2598
  %t2599 = getelementptr ptr, ptr %t2597, i32 1
  store ptr %t2595, ptr %t2599
  %t2600 = getelementptr ptr, ptr %t2597, i32 2
  store ptr %t2596, ptr %t2600
  %t2601 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2588, ptr %t2592, ptr %t2597, ptr %t2601, i32 3, i32 0)
  br label %L601
L601:
  br label %bb551
bb551:
  store i32 60, ptr %t15
  %t2602 = load i32, ptr %t13
  %t2603 = icmp slt i32 %t2602, 0
  br i1 %t2603, label %L30600, label %arith_if_zero457
arith_if_zero457:
  %t2604 = icmp eq i32 %t2602, 0
  br i1 %t2604, label %L600, label %L30600
L600:
  br label %bb554
bb554:
  store i32 0, ptr %t16
  store i32 1, ptr %t17
  %t2605 = sext i32 4 to i64
  %t2606 = sub i64 %t2605, 1
  %t2607 = mul i64 %t2606, 1
  %t2608 = add i64 0, %t2607
  %t2609 = mul i64 %t2608, 2
  %t2610 = getelementptr i8, ptr %t4, i64 %t2609
  %t2611 = alloca i8, i32 2
  %t2612 = getelementptr i8, ptr %t2611, i32 0
  store i8 77, ptr %t2612
  %t2613 = getelementptr i8, ptr %t2611, i32 1
  store i8 67, ptr %t2613
  %t2614 = alloca i32
  store i32 0, ptr %t2614
  br label %str_loop_cond458
str_loop_cond458:
  %t2615 = load i32, ptr %t2614
  %t2616 = icmp slt i32 %t2615, 2
  br i1 %t2616, label %str_loop_body459, label %str_loop_end463
str_loop_body459:
  %t2617 = icmp slt i32 %t2615, 2
  br i1 %t2617, label %str_copy460, label %str_pad461
str_copy460:
  %t2618 = getelementptr i8, ptr %t2611, i32 %t2615
  %t2619 = load i8, ptr %t2618
  %t2620 = getelementptr i8, ptr %t2610, i32 %t2615
  store i8 %t2619, ptr %t2620
  br label %str_loop_inc462
str_pad461:
  %t2621 = getelementptr i8, ptr %t2610, i32 %t2615
  store i8 32, ptr %t2621
  br label %str_loop_inc462
str_loop_inc462:
  %t2622 = add i32 %t2615, 1
  store i32 %t2622, ptr %t2614
  br label %str_loop_cond458
str_loop_end463:
  %t2623 = sext i32 5 to i64
  %t2624 = sub i64 %t2623, 1
  %t2625 = mul i64 %t2624, 1
  %t2626 = add i64 0, %t2625
  %t2627 = mul i64 %t2626, 2
  %t2628 = getelementptr i8, ptr %t4, i64 %t2627
  %t2629 = alloca i8, i32 2
  %t2630 = getelementptr i8, ptr %t2629, i32 0
  store i8 77, ptr %t2630
  %t2631 = getelementptr i8, ptr %t2629, i32 1
  store i8 67, ptr %t2631
  %t2632 = alloca i32
  store i32 0, ptr %t2632
  br label %str_loop_cond464
str_loop_cond464:
  %t2633 = load i32, ptr %t2632
  %t2634 = icmp slt i32 %t2633, 2
  br i1 %t2634, label %str_loop_body465, label %str_loop_end469
str_loop_body465:
  %t2635 = icmp slt i32 %t2633, 2
  br i1 %t2635, label %str_copy466, label %str_pad467
str_copy466:
  %t2636 = getelementptr i8, ptr %t2629, i32 %t2633
  %t2637 = load i8, ptr %t2636
  %t2638 = getelementptr i8, ptr %t2628, i32 %t2633
  store i8 %t2637, ptr %t2638
  br label %str_loop_inc468
str_pad467:
  %t2639 = getelementptr i8, ptr %t2628, i32 %t2633
  store i8 32, ptr %t2639
  br label %str_loop_inc468
str_loop_inc468:
  %t2640 = add i32 %t2633, 1
  store i32 %t2640, ptr %t2632
  br label %str_loop_cond464
str_loop_end469:
  %t2641 = sext i32 4 to i64
  %t2642 = sub i64 %t2641, 1
  %t2643 = mul i64 %t2642, 1
  %t2644 = add i64 0, %t2643
  %t2645 = mul i64 %t2644, 2
  %t2646 = getelementptr i8, ptr %t4, i64 %t2645
  %t2647 = sext i32 5 to i64
  %t2648 = sub i64 %t2647, 1
  %t2649 = mul i64 %t2648, 1
  %t2650 = add i64 0, %t2649
  %t2651 = mul i64 %t2650, 2
  %t2652 = getelementptr i8, ptr %t4, i64 %t2651
  %t2653 = call i32 @col6forge_char_compare(ptr %t2646, i32 2, ptr %t2652, i32 2)
  %t2654 = icmp sle i32 %t2653, 0
  br i1 %t2654, label %if_then470, label %L40600
if_then470:
  store i32 1, ptr %t16
  br label %L40600
L40600:
  %t2655 = load i32, ptr %t16
  %t2656 = sub i32 %t2655, 1
  %t2657 = icmp slt i32 %t2656, 0
  br i1 %t2657, label %L20600, label %arith_if_zero471
arith_if_zero471:
  %t2658 = icmp eq i32 %t2656, 0
  br i1 %t2658, label %L10600, label %L20600
L30600:
  %t2659 = load i32, ptr %t12
  %t2660 = add i32 %t2659, 1
  store i32 %t2660, ptr %t12
  br label %bb561
bb561:
  %t2661 = load i32, ptr %t9
  %t2662 = load i32, ptr %t15
  %t2663 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t2664 = alloca i32, i32 1
  %t2665 = getelementptr i32, ptr %t2664, i32 0
  store i32 %t2662, ptr %t2665
  %t2666 = alloca ptr, i32 1
  %t2667 = getelementptr ptr, ptr %t2666, i32 0
  store ptr %t2665, ptr %t2667
  %t2668 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2661, ptr %t2663, ptr %t2666, ptr %t2668, i32 1, i32 0)
  br label %bb562
bb562:
  %t2669 = load i32, ptr %t13
  %t2670 = icmp slt i32 %t2669, 0
  br i1 %t2670, label %L10600, label %arith_if_zero472
arith_if_zero472:
  %t2671 = icmp eq i32 %t2669, 0
  br i1 %t2671, label %L611, label %L20600
L10600:
  %t2672 = load i32, ptr %t10
  %t2673 = add i32 %t2672, 1
  store i32 %t2673, ptr %t10
  br label %bb564
bb564:
  %t2674 = load i32, ptr %t9
  %t2675 = load i32, ptr %t15
  %t2676 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t2677 = alloca i32, i32 1
  %t2678 = getelementptr i32, ptr %t2677, i32 0
  store i32 %t2675, ptr %t2678
  %t2679 = alloca ptr, i32 1
  %t2680 = getelementptr ptr, ptr %t2679, i32 0
  store ptr %t2678, ptr %t2680
  %t2681 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2674, ptr %t2676, ptr %t2679, ptr %t2681, i32 1, i32 0)
  br label %bb565
bb565:
  br label %L611
L20600:
  %t2682 = load i32, ptr %t11
  %t2683 = add i32 %t2682, 1
  store i32 %t2683, ptr %t11
  br label %bb567
bb567:
  %t2684 = load i32, ptr %t9
  %t2685 = load i32, ptr %t15
  %t2686 = load i32, ptr %t16
  %t2687 = load i32, ptr %t17
  %t2688 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t2689 = alloca i32, i32 3
  %t2690 = getelementptr i32, ptr %t2689, i32 0
  store i32 %t2685, ptr %t2690
  %t2691 = getelementptr i32, ptr %t2689, i32 1
  store i32 %t2686, ptr %t2691
  %t2692 = getelementptr i32, ptr %t2689, i32 2
  store i32 %t2687, ptr %t2692
  %t2693 = alloca ptr, i32 3
  %t2694 = getelementptr ptr, ptr %t2693, i32 0
  store ptr %t2690, ptr %t2694
  %t2695 = getelementptr ptr, ptr %t2693, i32 1
  store ptr %t2691, ptr %t2695
  %t2696 = getelementptr ptr, ptr %t2693, i32 2
  store ptr %t2692, ptr %t2696
  %t2697 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2684, ptr %t2688, ptr %t2693, ptr %t2697, i32 3, i32 0)
  br label %L611
L611:
  br label %bb569
bb569:
  %t2698 = load i32, ptr %t9
  %t2699 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2698, ptr %t2699, ptr null, ptr null, i32 0, i32 0)
  br label %bb570
bb570:
  %t2700 = load i32, ptr %t9
  %t2701 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2700, ptr %t2701, ptr null, ptr null, i32 0, i32 0)
  br label %bb571
bb571:
  %t2702 = load i32, ptr %t9
  %t2703 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2702, ptr %t2703, ptr null, ptr null, i32 0, i32 0)
  br label %bb572
bb572:
  %t2704 = load i32, ptr %t9
  %t2705 = getelementptr [43 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2704, ptr %t2705, ptr null, ptr null, i32 0, i32 0)
  br label %bb573
bb573:
  %t2706 = load i32, ptr %t9
  %t2707 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2706, ptr %t2707, ptr null, ptr null, i32 0, i32 0)
  br label %bb574
bb574:
  %t2708 = load i32, ptr %t9
  %t2709 = load i32, ptr %t11
  %t2710 = getelementptr [38 x i8], ptr @str17, i32 0, i32 0
  %t2711 = alloca i32, i32 1
  %t2712 = getelementptr i32, ptr %t2711, i32 0
  store i32 %t2709, ptr %t2712
  %t2713 = alloca ptr, i32 1
  %t2714 = getelementptr ptr, ptr %t2713, i32 0
  store ptr %t2712, ptr %t2714
  %t2715 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2708, ptr %t2710, ptr %t2713, ptr %t2715, i32 1, i32 0)
  br label %bb575
bb575:
  %t2716 = load i32, ptr %t9
  %t2717 = load i32, ptr %t10
  %t2718 = getelementptr [38 x i8], ptr @str18, i32 0, i32 0
  %t2719 = alloca i32, i32 1
  %t2720 = getelementptr i32, ptr %t2719, i32 0
  store i32 %t2717, ptr %t2720
  %t2721 = alloca ptr, i32 1
  %t2722 = getelementptr ptr, ptr %t2721, i32 0
  store ptr %t2720, ptr %t2722
  %t2723 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2716, ptr %t2718, ptr %t2721, ptr %t2723, i32 1, i32 0)
  br label %bb576
bb576:
  %t2724 = load i32, ptr %t9
  %t2725 = load i32, ptr %t12
  %t2726 = getelementptr [39 x i8], ptr @str19, i32 0, i32 0
  %t2727 = alloca i32, i32 1
  %t2728 = getelementptr i32, ptr %t2727, i32 0
  store i32 %t2725, ptr %t2728
  %t2729 = alloca ptr, i32 1
  %t2730 = getelementptr ptr, ptr %t2729, i32 0
  store ptr %t2728, ptr %t2730
  %t2731 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2724, ptr %t2726, ptr %t2729, ptr %t2731, i32 1, i32 0)
  br label %bb577
bb577:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
L90001:
  br label %L90000
L90000:
  br label %L80000
L80000:
  br label %L80002
L80002:
  br label %L80010
L80010:
  br label %L80012
L80012:
  br label %L80018
L80018:
  br label %L90002
L90002:
  br label %L90004
L90004:
  br label %L90006
L90006:
  br label %L90008
L90008:
  br label %L90010
L90010:
  br label %L90012
L90012:
  br label %L90014
L90014:
  br label %L90016
L90016:
  br label %L90020
L90020:
  br label %L90022
L90022:
  br label %L90024
L90024:
  br label %exit
exit:
  ret void
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str2 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@str3 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str4 = private unnamed_addr constant [49 x i8] c"         FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@str5 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@str6 = private unnamed_addr constant [32 x i8] c"                         FM203\0A\00", align 1
@str7 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@str8 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@str9 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM203.f\00", align 1
@str10 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str11 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str14 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str15 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str16 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM203\0A\00", align 1
@str17 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@str18 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@str19 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm203_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare void @llvm.trap()
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare void @exit(i32)
