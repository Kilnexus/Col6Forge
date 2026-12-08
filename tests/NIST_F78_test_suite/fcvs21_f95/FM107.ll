; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM107.f"
@fmt_fm107_77701 = private unnamed_addr constant [242 x i8] c"%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm107_77702 = private unnamed_addr constant [69 x i8] c"          PREMATURE EOF ONLY %3d RECORDS LUN %2d OUT OF %3d RECORDS\0A\00", align 1
@fmt_fm107_77703 = private unnamed_addr constant [45 x i8] c"          FILE ON LUN %2d OK... %3d RECORDS\0A\00", align 1
@fmt_fm107_77704 = private unnamed_addr constant [58 x i8] c"          FILE ON LUN %2d NO EOF.. MORE THAN %3d RECORDS\0A\00", align 1
@fmt_fm107_77705 = private unnamed_addr constant [243 x i8] c" %1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm107_77706 = private unnamed_addr constant [56 x i8] c"          FILE I06 CREATED WITH 137 SEQUENTIAL RECORDS\0A\00", align 1
@fmt_fm107_77751 = private unnamed_addr constant [53 x i8] c"%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\0A\00", align 1
@fmt_fm107_77752 = private unnamed_addr constant [32 x i8] c"%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d\0A\00", align 1
@fmt_fm107_77753 = private unnamed_addr constant [69 x i8] c"\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\0A\00", align 1
@fmt_fm107_90000 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm107_90002 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm107_90001 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm107_90003 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm107_90004 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm107_90005 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm107_90006 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm107_90011 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm107_90008 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@fmt_fm107_90009 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@fmt_fm107_90010 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
@fmt_fm107_80001 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm107_80002 = private unnamed_addr constant [21 x i8] c"     %5d       FAIL\0A\00", align 1
@fmt_fm107_80003 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@fmt_fm107_80004 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm107_80005 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm107_90007 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM107\0A\00", align 1
define void @fm107_() {
entry:
  %t0 = alloca i32, i32 620
  %t1 = alloca i32, i32 620
  %t2 = alloca i32, i32 27
  %t3 = alloca i8, i32 136
  %t4 = alloca i8
  %t5 = alloca i32
  %t6 = alloca i32
  %t7 = alloca i32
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
  %t18 = alloca i32
  %t19 = alloca i32
  %t20 = alloca i32
  %t21 = alloca i32
  %t22 = alloca i32
  %t23 = alloca i32
  %t24 = alloca i32
  %t25 = alloca i32
  %t26 = alloca i32
  br label %bb0
bb0:
  %t27 = alloca i8
  %t28 = getelementptr i8, ptr %t27, i32 0
  store i8 57, ptr %t28
  %t29 = alloca i32
  store i32 0, ptr %t29
  br label %str_loop_cond0
str_loop_cond0:
  %t30 = load i32, ptr %t29
  %t31 = icmp slt i32 %t30, 1
  br i1 %t31, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t32 = icmp slt i32 %t30, 1
  br i1 %t32, label %str_copy2, label %str_pad3
str_copy2:
  %t33 = getelementptr i8, ptr %t27, i32 %t30
  %t34 = load i8, ptr %t33
  %t35 = getelementptr i8, ptr %t4, i32 %t30
  store i8 %t34, ptr %t35
  br label %str_loop_inc4
str_pad3:
  %t36 = getelementptr i8, ptr %t4, i32 %t30
  store i8 32, ptr %t36
  br label %str_loop_inc4
str_loop_inc4:
  %t37 = add i32 %t30, 1
  store i32 %t37, ptr %t29
  br label %str_loop_cond0
str_loop_end5:
  br label %L77701
L77701:
  br label %L77702
L77702:
  br label %L77703
L77703:
  br label %L77704
L77704:
  br label %L77705
L77705:
  br label %L77706
L77706:
  br label %L77751
L77751:
  br label %L77752
L77752:
  br label %L77753
L77753:
  br label %bb10
bb10:
  store i32 5, ptr %t5
  store i32 6, ptr %t6
  store i32 0, ptr %t7
  store i32 0, ptr %t8
  store i32 0, ptr %t9
  store i32 0, ptr %t10
  %t38 = load i32, ptr %t6
  %t39 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t38, ptr %t39, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t40 = load i32, ptr %t6
  %t41 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t40, ptr %t41, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t42 = load i32, ptr %t6
  %t43 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t42, ptr %t43, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t44 = load i32, ptr %t6
  %t45 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t44, ptr %t45, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t46 = load i32, ptr %t6
  %t47 = getelementptr [35 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t46, ptr %t47, ptr null, ptr null, i32 0, i32 0)
  br label %bb21
bb21:
  %t48 = load i32, ptr %t6
  %t49 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t48, ptr %t49, ptr null, ptr null, i32 0, i32 0)
  br label %bb22
bb22:
  %t50 = load i32, ptr %t6
  %t51 = getelementptr [51 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t50, ptr %t51, ptr null, ptr null, i32 0, i32 0)
  br label %bb23
bb23:
  %t52 = load i32, ptr %t6
  %t53 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t52, ptr %t53, ptr null, ptr null, i32 0, i32 0)
  br label %bb24
bb24:
  %t54 = load i32, ptr %t6
  %t55 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t54, ptr %t55, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t56 = load i32, ptr %t6
  %t57 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t56, ptr %t57, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t58 = load i32, ptr %t6
  %t59 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t58, ptr %t59, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t60 = load i32, ptr %t6
  %t61 = getelementptr [54 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t60, ptr %t61, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t62 = load i32, ptr %t6
  %t63 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t62, ptr %t63, ptr null, ptr null, i32 0, i32 0)
  br label %bb29
bb29:
  %t64 = load i32, ptr %t6
  %t65 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t64, ptr %t65, ptr null, ptr null, i32 0, i32 0)
  br label %bb30
bb30:
  store i32 7, ptr %t11
  store i32 107, ptr %t12
  store i32 08, ptr %t13
  %t66 = load i32, ptr %t11
  store i32 %t66, ptr %t14
  store i32 137, ptr %t15
  store i32 80, ptr %t16
  store i32 0000, ptr %t17
  br label %do_prelude6
do_prelude6:
  store i32 1, ptr %t18
  %t67 = icmp sle i32 1, 31
  %t68 = icmp ne i32 1, 0
  br i1 %t68, label %do_trip_range9, label %do_trip_zero_step10
do_trip_zero_step10:
  %t69 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t69, i32 155, i32 7)
  %t70 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t70)
  call void @llvm.trap()
  unreachable
do_trip_range9:
  br i1 %t67, label %do_trip_calc7, label %do_trip_empty8
do_trip_calc7:
  %t71 = sub i32 31, 1
  %t72 = add i32 %t71, 1
  %t73 = sdiv i32 %t72, 1
  %t74 = sext i32 %t73 to i64
  br label %do_trip_done11
do_trip_empty8:
  br label %do_trip_done11
do_trip_done11:
  %t75 = phi i64 [ %t74, %do_trip_calc7 ], [ 0, %do_trip_empty8 ]
  br label %do_test12
do_test12:
  %t76 = phi i64 [ 0, %do_trip_done11 ], [ %t77, %do_inc13 ]
  %t78 = icmp slt i64 %t76, %t75
  br i1 %t78, label %bb38, label %bb42
bb38:
  br label %do_prelude14
do_prelude14:
  store i32 1, ptr %t19
  %t79 = icmp sle i32 1, 20
  %t80 = icmp ne i32 1, 0
  br i1 %t80, label %do_trip_range17, label %do_trip_zero_step18
do_trip_zero_step18:
  %t81 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t81, i32 156, i32 7)
  %t82 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t82)
  call void @llvm.trap()
  unreachable
do_trip_range17:
  br i1 %t79, label %do_trip_calc15, label %do_trip_empty16
do_trip_calc15:
  %t83 = sub i32 20, 1
  %t84 = add i32 %t83, 1
  %t85 = sdiv i32 %t84, 1
  %t86 = sext i32 %t85 to i64
  br label %do_trip_done19
do_trip_empty16:
  br label %do_trip_done19
do_trip_done19:
  %t87 = phi i64 [ %t86, %do_trip_calc15 ], [ 0, %do_trip_empty16 ]
  br label %do_test20
do_test20:
  %t88 = phi i64 [ 0, %do_trip_done19 ], [ %t89, %do_inc21 ]
  %t90 = icmp slt i64 %t88, %t87
  br i1 %t90, label %bb39, label %L1143
bb39:
  %t91 = load i32, ptr %t18
  %t92 = sext i32 %t91 to i64
  %t93 = sub i64 %t92, 1
  %t94 = mul i64 %t93, 1
  %t95 = add i64 0, %t94
  %t96 = load i32, ptr %t19
  %t97 = sext i32 %t96 to i64
  %t98 = sub i64 %t97, 1
  %t99 = sext i32 31 to i64
  %t100 = mul i64 1, %t99
  %t101 = mul i64 %t98, %t100
  %t102 = add i64 %t95, %t101
  %t103 = getelementptr i32, ptr %t0, i64 %t102
  %t104 = load i32, ptr %t18
  %t105 = load i32, ptr %t19
  %t106 = add i32 %t104, %t105
  %t107 = add i32 %t106, 99
  store i32 %t107, ptr %t103
  br label %L1142
L1142:
  br label %do_inc21
do_inc21:
  %t108 = load i32, ptr %t19
  %t109 = add i32 %t108, 1
  store i32 %t109, ptr %t19
  %t89 = add i64 %t88, 1
  br label %do_test20
L1143:
  br label %do_inc13
do_inc13:
  %t110 = load i32, ptr %t18
  %t111 = add i32 %t110, 1
  store i32 %t111, ptr %t18
  %t77 = add i64 %t76, 1
  br label %do_test12
bb42:
  br label %do_prelude22
do_prelude22:
  store i32 1, ptr %t18
  %t112 = icmp sle i32 1, 31
  %t113 = icmp ne i32 1, 0
  br i1 %t113, label %do_trip_range25, label %do_trip_zero_step26
do_trip_zero_step26:
  %t114 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t114, i32 161, i32 7)
  %t115 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t115)
  call void @llvm.trap()
  unreachable
do_trip_range25:
  br i1 %t112, label %do_trip_calc23, label %do_trip_empty24
do_trip_calc23:
  %t116 = sub i32 31, 1
  %t117 = add i32 %t116, 1
  %t118 = sdiv i32 %t117, 1
  %t119 = sext i32 %t118 to i64
  br label %do_trip_done27
do_trip_empty24:
  br label %do_trip_done27
do_trip_done27:
  %t120 = phi i64 [ %t119, %do_trip_calc23 ], [ 0, %do_trip_empty24 ]
  br label %do_test28
do_test28:
  %t121 = phi i64 [ 0, %do_trip_done27 ], [ %t122, %do_inc29 ]
  %t123 = icmp slt i64 %t121, %t120
  br i1 %t123, label %bb43, label %bb49
bb43:
  br label %do_prelude30
do_prelude30:
  store i32 1, ptr %t19
  %t124 = icmp sle i32 1, 10
  %t125 = icmp ne i32 1, 0
  br i1 %t125, label %do_trip_range33, label %do_trip_zero_step34
do_trip_zero_step34:
  %t126 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t126, i32 162, i32 7)
  %t127 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t127)
  call void @llvm.trap()
  unreachable
do_trip_range33:
  br i1 %t124, label %do_trip_calc31, label %do_trip_empty32
do_trip_calc31:
  %t128 = sub i32 10, 1
  %t129 = add i32 %t128, 1
  %t130 = sdiv i32 %t129, 1
  %t131 = sext i32 %t130 to i64
  br label %do_trip_done35
do_trip_empty32:
  br label %do_trip_done35
do_trip_done35:
  %t132 = phi i64 [ %t131, %do_trip_calc31 ], [ 0, %do_trip_empty32 ]
  br label %do_test36
do_test36:
  %t133 = phi i64 [ 0, %do_trip_done35 ], [ %t134, %do_inc37 ]
  %t135 = icmp slt i64 %t133, %t132
  br i1 %t135, label %bb44, label %L1146
bb44:
  br label %do_prelude38
do_prelude38:
  store i32 1, ptr %t20
  %t136 = icmp sle i32 1, 2
  %t137 = icmp ne i32 1, 0
  br i1 %t137, label %do_trip_range41, label %do_trip_zero_step42
do_trip_zero_step42:
  %t138 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t138, i32 163, i32 7)
  %t139 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t139)
  call void @llvm.trap()
  unreachable
do_trip_range41:
  br i1 %t136, label %do_trip_calc39, label %do_trip_empty40
do_trip_calc39:
  %t140 = sub i32 2, 1
  %t141 = add i32 %t140, 1
  %t142 = sdiv i32 %t141, 1
  %t143 = sext i32 %t142 to i64
  br label %do_trip_done43
do_trip_empty40:
  br label %do_trip_done43
do_trip_done43:
  %t144 = phi i64 [ %t143, %do_trip_calc39 ], [ 0, %do_trip_empty40 ]
  br label %do_test44
do_test44:
  %t145 = phi i64 [ 0, %do_trip_done43 ], [ %t146, %do_inc45 ]
  %t147 = icmp slt i64 %t145, %t144
  br i1 %t147, label %bb45, label %L1145
bb45:
  %t148 = load i32, ptr %t18
  %t149 = sext i32 %t148 to i64
  %t150 = sub i64 %t149, 1
  %t151 = mul i64 %t150, 1
  %t152 = add i64 0, %t151
  %t153 = load i32, ptr %t19
  %t154 = sext i32 %t153 to i64
  %t155 = sub i64 %t154, 1
  %t156 = sext i32 31 to i64
  %t157 = mul i64 1, %t156
  %t158 = mul i64 %t155, %t157
  %t159 = add i64 %t152, %t158
  %t160 = load i32, ptr %t20
  %t161 = sext i32 %t160 to i64
  %t162 = sub i64 %t161, 1
  %t163 = sext i32 31 to i64
  %t164 = mul i64 1, %t163
  %t165 = sext i32 10 to i64
  %t166 = mul i64 %t164, %t165
  %t167 = mul i64 %t162, %t166
  %t168 = add i64 %t159, %t167
  %t169 = getelementptr i32, ptr %t1, i64 %t168
  %t170 = load i32, ptr %t18
  %t171 = load i32, ptr %t19
  %t172 = add i32 %t170, %t171
  %t173 = load i32, ptr %t20
  %t174 = add i32 %t172, %t173
  %t175 = add i32 %t174, 298
  store i32 %t175, ptr %t169
  br label %L1144
L1144:
  br label %do_inc45
do_inc45:
  %t176 = load i32, ptr %t20
  %t177 = add i32 %t176, 1
  store i32 %t177, ptr %t20
  %t146 = add i64 %t145, 1
  br label %do_test44
L1145:
  br label %do_inc37
do_inc37:
  %t178 = load i32, ptr %t19
  %t179 = add i32 %t178, 1
  store i32 %t179, ptr %t19
  %t134 = add i64 %t133, 1
  br label %do_test36
L1146:
  br label %do_inc29
do_inc29:
  %t180 = load i32, ptr %t18
  %t181 = add i32 %t180, 1
  store i32 %t181, ptr %t18
  %t122 = add i64 %t121, 1
  br label %do_test28
bb49:
  store i32 1, ptr %t21
  br label %do_prelude46
do_prelude46:
  store i32 1, ptr %t18
  %t182 = icmp sle i32 1, 31
  %t183 = icmp ne i32 1, 0
  br i1 %t183, label %do_trip_range49, label %do_trip_zero_step50
do_trip_zero_step50:
  %t184 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t184, i32 169, i32 7)
  %t185 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t185)
  call void @llvm.trap()
  unreachable
do_trip_range49:
  br i1 %t182, label %do_trip_calc47, label %do_trip_empty48
do_trip_calc47:
  %t186 = sub i32 31, 1
  %t187 = add i32 %t186, 1
  %t188 = sdiv i32 %t187, 1
  %t189 = sext i32 %t188 to i64
  br label %do_trip_done51
do_trip_empty48:
  br label %do_trip_done51
do_trip_done51:
  %t190 = phi i64 [ %t189, %do_trip_calc47 ], [ 0, %do_trip_empty48 ]
  br label %do_test52
do_test52:
  %t191 = phi i64 [ 0, %do_trip_done51 ], [ %t192, %do_inc53 ]
  %t193 = icmp slt i64 %t191, %t190
  br i1 %t193, label %bb51, label %bb59
bb51:
  %t194 = load i32, ptr %t18
  %t195 = icmp eq i32 %t194, 31
  br i1 %t195, label %if_then54, label %bb52
if_then54:
  store i32 9999, ptr %t17
  br label %bb52
bb52:
  %t196 = load i32, ptr %t21
  %t197 = sub i32 %t196, 1
  %t198 = icmp slt i32 %t197, 0
  br i1 %t198, label %L1147, label %arith_if_zero55
arith_if_zero55:
  %t199 = icmp eq i32 %t197, 0
  br i1 %t199, label %L1147, label %L1148
L1147:
  %t200 = load i32, ptr %t11
  %t201 = load i32, ptr %t12
  %t202 = load i32, ptr %t13
  %t203 = load i32, ptr %t14
  %t204 = load i32, ptr %t18
  %t205 = load i32, ptr %t15
  %t206 = load i32, ptr %t16
  %t207 = load i32, ptr %t17
  %t208 = load i32, ptr %t18
  %t209 = sext i32 %t208 to i64
  %t210 = sub i64 %t209, 1
  %t211 = mul i64 %t210, 1
  %t212 = add i64 0, %t211
  %t213 = sext i32 1 to i64
  %t214 = sub i64 %t213, 1
  %t215 = sext i32 31 to i64
  %t216 = mul i64 1, %t215
  %t217 = mul i64 %t214, %t216
  %t218 = add i64 %t212, %t217
  %t219 = getelementptr i32, ptr %t0, i64 %t218
  %t220 = load i32, ptr %t18
  %t221 = sext i32 %t220 to i64
  %t222 = sub i64 %t221, 1
  %t223 = mul i64 %t222, 1
  %t224 = add i64 0, %t223
  %t225 = sext i32 1 to i64
  %t226 = sub i64 %t225, 1
  %t227 = sext i32 31 to i64
  %t228 = mul i64 1, %t227
  %t229 = mul i64 %t226, %t228
  %t230 = add i64 %t224, %t229
  %t231 = getelementptr i32, ptr %t0, i64 %t230
  %t232 = load i32, ptr %t231
  %t233 = load i32, ptr %t18
  %t234 = sext i32 %t233 to i64
  %t235 = sub i64 %t234, 1
  %t236 = mul i64 %t235, 1
  %t237 = add i64 0, %t236
  %t238 = sext i32 2 to i64
  %t239 = sub i64 %t238, 1
  %t240 = sext i32 31 to i64
  %t241 = mul i64 1, %t240
  %t242 = mul i64 %t239, %t241
  %t243 = add i64 %t237, %t242
  %t244 = getelementptr i32, ptr %t0, i64 %t243
  %t245 = load i32, ptr %t18
  %t246 = sext i32 %t245 to i64
  %t247 = sub i64 %t246, 1
  %t248 = mul i64 %t247, 1
  %t249 = add i64 0, %t248
  %t250 = sext i32 2 to i64
  %t251 = sub i64 %t250, 1
  %t252 = sext i32 31 to i64
  %t253 = mul i64 1, %t252
  %t254 = mul i64 %t251, %t253
  %t255 = add i64 %t249, %t254
  %t256 = getelementptr i32, ptr %t0, i64 %t255
  %t257 = load i32, ptr %t256
  %t258 = load i32, ptr %t18
  %t259 = sext i32 %t258 to i64
  %t260 = sub i64 %t259, 1
  %t261 = mul i64 %t260, 1
  %t262 = add i64 0, %t261
  %t263 = sext i32 3 to i64
  %t264 = sub i64 %t263, 1
  %t265 = sext i32 31 to i64
  %t266 = mul i64 1, %t265
  %t267 = mul i64 %t264, %t266
  %t268 = add i64 %t262, %t267
  %t269 = getelementptr i32, ptr %t0, i64 %t268
  %t270 = load i32, ptr %t18
  %t271 = sext i32 %t270 to i64
  %t272 = sub i64 %t271, 1
  %t273 = mul i64 %t272, 1
  %t274 = add i64 0, %t273
  %t275 = sext i32 3 to i64
  %t276 = sub i64 %t275, 1
  %t277 = sext i32 31 to i64
  %t278 = mul i64 1, %t277
  %t279 = mul i64 %t276, %t278
  %t280 = add i64 %t274, %t279
  %t281 = getelementptr i32, ptr %t0, i64 %t280
  %t282 = load i32, ptr %t281
  %t283 = load i32, ptr %t18
  %t284 = sext i32 %t283 to i64
  %t285 = sub i64 %t284, 1
  %t286 = mul i64 %t285, 1
  %t287 = add i64 0, %t286
  %t288 = sext i32 4 to i64
  %t289 = sub i64 %t288, 1
  %t290 = sext i32 31 to i64
  %t291 = mul i64 1, %t290
  %t292 = mul i64 %t289, %t291
  %t293 = add i64 %t287, %t292
  %t294 = getelementptr i32, ptr %t0, i64 %t293
  %t295 = load i32, ptr %t18
  %t296 = sext i32 %t295 to i64
  %t297 = sub i64 %t296, 1
  %t298 = mul i64 %t297, 1
  %t299 = add i64 0, %t298
  %t300 = sext i32 4 to i64
  %t301 = sub i64 %t300, 1
  %t302 = sext i32 31 to i64
  %t303 = mul i64 1, %t302
  %t304 = mul i64 %t301, %t303
  %t305 = add i64 %t299, %t304
  %t306 = getelementptr i32, ptr %t0, i64 %t305
  %t307 = load i32, ptr %t306
  %t308 = load i32, ptr %t18
  %t309 = sext i32 %t308 to i64
  %t310 = sub i64 %t309, 1
  %t311 = mul i64 %t310, 1
  %t312 = add i64 0, %t311
  %t313 = sext i32 5 to i64
  %t314 = sub i64 %t313, 1
  %t315 = sext i32 31 to i64
  %t316 = mul i64 1, %t315
  %t317 = mul i64 %t314, %t316
  %t318 = add i64 %t312, %t317
  %t319 = getelementptr i32, ptr %t0, i64 %t318
  %t320 = load i32, ptr %t18
  %t321 = sext i32 %t320 to i64
  %t322 = sub i64 %t321, 1
  %t323 = mul i64 %t322, 1
  %t324 = add i64 0, %t323
  %t325 = sext i32 5 to i64
  %t326 = sub i64 %t325, 1
  %t327 = sext i32 31 to i64
  %t328 = mul i64 1, %t327
  %t329 = mul i64 %t326, %t328
  %t330 = add i64 %t324, %t329
  %t331 = getelementptr i32, ptr %t0, i64 %t330
  %t332 = load i32, ptr %t331
  %t333 = load i32, ptr %t18
  %t334 = sext i32 %t333 to i64
  %t335 = sub i64 %t334, 1
  %t336 = mul i64 %t335, 1
  %t337 = add i64 0, %t336
  %t338 = sext i32 6 to i64
  %t339 = sub i64 %t338, 1
  %t340 = sext i32 31 to i64
  %t341 = mul i64 1, %t340
  %t342 = mul i64 %t339, %t341
  %t343 = add i64 %t337, %t342
  %t344 = getelementptr i32, ptr %t0, i64 %t343
  %t345 = load i32, ptr %t18
  %t346 = sext i32 %t345 to i64
  %t347 = sub i64 %t346, 1
  %t348 = mul i64 %t347, 1
  %t349 = add i64 0, %t348
  %t350 = sext i32 6 to i64
  %t351 = sub i64 %t350, 1
  %t352 = sext i32 31 to i64
  %t353 = mul i64 1, %t352
  %t354 = mul i64 %t351, %t353
  %t355 = add i64 %t349, %t354
  %t356 = getelementptr i32, ptr %t0, i64 %t355
  %t357 = load i32, ptr %t356
  %t358 = load i32, ptr %t18
  %t359 = sext i32 %t358 to i64
  %t360 = sub i64 %t359, 1
  %t361 = mul i64 %t360, 1
  %t362 = add i64 0, %t361
  %t363 = sext i32 7 to i64
  %t364 = sub i64 %t363, 1
  %t365 = sext i32 31 to i64
  %t366 = mul i64 1, %t365
  %t367 = mul i64 %t364, %t366
  %t368 = add i64 %t362, %t367
  %t369 = getelementptr i32, ptr %t0, i64 %t368
  %t370 = load i32, ptr %t18
  %t371 = sext i32 %t370 to i64
  %t372 = sub i64 %t371, 1
  %t373 = mul i64 %t372, 1
  %t374 = add i64 0, %t373
  %t375 = sext i32 7 to i64
  %t376 = sub i64 %t375, 1
  %t377 = sext i32 31 to i64
  %t378 = mul i64 1, %t377
  %t379 = mul i64 %t376, %t378
  %t380 = add i64 %t374, %t379
  %t381 = getelementptr i32, ptr %t0, i64 %t380
  %t382 = load i32, ptr %t381
  %t383 = load i32, ptr %t18
  %t384 = sext i32 %t383 to i64
  %t385 = sub i64 %t384, 1
  %t386 = mul i64 %t385, 1
  %t387 = add i64 0, %t386
  %t388 = sext i32 8 to i64
  %t389 = sub i64 %t388, 1
  %t390 = sext i32 31 to i64
  %t391 = mul i64 1, %t390
  %t392 = mul i64 %t389, %t391
  %t393 = add i64 %t387, %t392
  %t394 = getelementptr i32, ptr %t0, i64 %t393
  %t395 = load i32, ptr %t18
  %t396 = sext i32 %t395 to i64
  %t397 = sub i64 %t396, 1
  %t398 = mul i64 %t397, 1
  %t399 = add i64 0, %t398
  %t400 = sext i32 8 to i64
  %t401 = sub i64 %t400, 1
  %t402 = sext i32 31 to i64
  %t403 = mul i64 1, %t402
  %t404 = mul i64 %t401, %t403
  %t405 = add i64 %t399, %t404
  %t406 = getelementptr i32, ptr %t0, i64 %t405
  %t407 = load i32, ptr %t406
  %t408 = load i32, ptr %t18
  %t409 = sext i32 %t408 to i64
  %t410 = sub i64 %t409, 1
  %t411 = mul i64 %t410, 1
  %t412 = add i64 0, %t411
  %t413 = sext i32 9 to i64
  %t414 = sub i64 %t413, 1
  %t415 = sext i32 31 to i64
  %t416 = mul i64 1, %t415
  %t417 = mul i64 %t414, %t416
  %t418 = add i64 %t412, %t417
  %t419 = getelementptr i32, ptr %t0, i64 %t418
  %t420 = load i32, ptr %t18
  %t421 = sext i32 %t420 to i64
  %t422 = sub i64 %t421, 1
  %t423 = mul i64 %t422, 1
  %t424 = add i64 0, %t423
  %t425 = sext i32 9 to i64
  %t426 = sub i64 %t425, 1
  %t427 = sext i32 31 to i64
  %t428 = mul i64 1, %t427
  %t429 = mul i64 %t426, %t428
  %t430 = add i64 %t424, %t429
  %t431 = getelementptr i32, ptr %t0, i64 %t430
  %t432 = load i32, ptr %t431
  %t433 = load i32, ptr %t18
  %t434 = sext i32 %t433 to i64
  %t435 = sub i64 %t434, 1
  %t436 = mul i64 %t435, 1
  %t437 = add i64 0, %t436
  %t438 = sext i32 10 to i64
  %t439 = sub i64 %t438, 1
  %t440 = sext i32 31 to i64
  %t441 = mul i64 1, %t440
  %t442 = mul i64 %t439, %t441
  %t443 = add i64 %t437, %t442
  %t444 = getelementptr i32, ptr %t0, i64 %t443
  %t445 = load i32, ptr %t18
  %t446 = sext i32 %t445 to i64
  %t447 = sub i64 %t446, 1
  %t448 = mul i64 %t447, 1
  %t449 = add i64 0, %t448
  %t450 = sext i32 10 to i64
  %t451 = sub i64 %t450, 1
  %t452 = sext i32 31 to i64
  %t453 = mul i64 1, %t452
  %t454 = mul i64 %t451, %t453
  %t455 = add i64 %t449, %t454
  %t456 = getelementptr i32, ptr %t0, i64 %t455
  %t457 = load i32, ptr %t456
  %t458 = load i32, ptr %t18
  %t459 = sext i32 %t458 to i64
  %t460 = sub i64 %t459, 1
  %t461 = mul i64 %t460, 1
  %t462 = add i64 0, %t461
  %t463 = sext i32 11 to i64
  %t464 = sub i64 %t463, 1
  %t465 = sext i32 31 to i64
  %t466 = mul i64 1, %t465
  %t467 = mul i64 %t464, %t466
  %t468 = add i64 %t462, %t467
  %t469 = getelementptr i32, ptr %t0, i64 %t468
  %t470 = load i32, ptr %t18
  %t471 = sext i32 %t470 to i64
  %t472 = sub i64 %t471, 1
  %t473 = mul i64 %t472, 1
  %t474 = add i64 0, %t473
  %t475 = sext i32 11 to i64
  %t476 = sub i64 %t475, 1
  %t477 = sext i32 31 to i64
  %t478 = mul i64 1, %t477
  %t479 = mul i64 %t476, %t478
  %t480 = add i64 %t474, %t479
  %t481 = getelementptr i32, ptr %t0, i64 %t480
  %t482 = load i32, ptr %t481
  %t483 = load i32, ptr %t18
  %t484 = sext i32 %t483 to i64
  %t485 = sub i64 %t484, 1
  %t486 = mul i64 %t485, 1
  %t487 = add i64 0, %t486
  %t488 = sext i32 12 to i64
  %t489 = sub i64 %t488, 1
  %t490 = sext i32 31 to i64
  %t491 = mul i64 1, %t490
  %t492 = mul i64 %t489, %t491
  %t493 = add i64 %t487, %t492
  %t494 = getelementptr i32, ptr %t0, i64 %t493
  %t495 = load i32, ptr %t18
  %t496 = sext i32 %t495 to i64
  %t497 = sub i64 %t496, 1
  %t498 = mul i64 %t497, 1
  %t499 = add i64 0, %t498
  %t500 = sext i32 12 to i64
  %t501 = sub i64 %t500, 1
  %t502 = sext i32 31 to i64
  %t503 = mul i64 1, %t502
  %t504 = mul i64 %t501, %t503
  %t505 = add i64 %t499, %t504
  %t506 = getelementptr i32, ptr %t0, i64 %t505
  %t507 = load i32, ptr %t506
  %t508 = load i32, ptr %t18
  %t509 = sext i32 %t508 to i64
  %t510 = sub i64 %t509, 1
  %t511 = mul i64 %t510, 1
  %t512 = add i64 0, %t511
  %t513 = sext i32 13 to i64
  %t514 = sub i64 %t513, 1
  %t515 = sext i32 31 to i64
  %t516 = mul i64 1, %t515
  %t517 = mul i64 %t514, %t516
  %t518 = add i64 %t512, %t517
  %t519 = getelementptr i32, ptr %t0, i64 %t518
  %t520 = load i32, ptr %t18
  %t521 = sext i32 %t520 to i64
  %t522 = sub i64 %t521, 1
  %t523 = mul i64 %t522, 1
  %t524 = add i64 0, %t523
  %t525 = sext i32 13 to i64
  %t526 = sub i64 %t525, 1
  %t527 = sext i32 31 to i64
  %t528 = mul i64 1, %t527
  %t529 = mul i64 %t526, %t528
  %t530 = add i64 %t524, %t529
  %t531 = getelementptr i32, ptr %t0, i64 %t530
  %t532 = load i32, ptr %t531
  %t533 = load i32, ptr %t18
  %t534 = sext i32 %t533 to i64
  %t535 = sub i64 %t534, 1
  %t536 = mul i64 %t535, 1
  %t537 = add i64 0, %t536
  %t538 = sext i32 14 to i64
  %t539 = sub i64 %t538, 1
  %t540 = sext i32 31 to i64
  %t541 = mul i64 1, %t540
  %t542 = mul i64 %t539, %t541
  %t543 = add i64 %t537, %t542
  %t544 = getelementptr i32, ptr %t0, i64 %t543
  %t545 = load i32, ptr %t18
  %t546 = sext i32 %t545 to i64
  %t547 = sub i64 %t546, 1
  %t548 = mul i64 %t547, 1
  %t549 = add i64 0, %t548
  %t550 = sext i32 14 to i64
  %t551 = sub i64 %t550, 1
  %t552 = sext i32 31 to i64
  %t553 = mul i64 1, %t552
  %t554 = mul i64 %t551, %t553
  %t555 = add i64 %t549, %t554
  %t556 = getelementptr i32, ptr %t0, i64 %t555
  %t557 = load i32, ptr %t556
  %t558 = load i32, ptr %t18
  %t559 = sext i32 %t558 to i64
  %t560 = sub i64 %t559, 1
  %t561 = mul i64 %t560, 1
  %t562 = add i64 0, %t561
  %t563 = sext i32 15 to i64
  %t564 = sub i64 %t563, 1
  %t565 = sext i32 31 to i64
  %t566 = mul i64 1, %t565
  %t567 = mul i64 %t564, %t566
  %t568 = add i64 %t562, %t567
  %t569 = getelementptr i32, ptr %t0, i64 %t568
  %t570 = load i32, ptr %t18
  %t571 = sext i32 %t570 to i64
  %t572 = sub i64 %t571, 1
  %t573 = mul i64 %t572, 1
  %t574 = add i64 0, %t573
  %t575 = sext i32 15 to i64
  %t576 = sub i64 %t575, 1
  %t577 = sext i32 31 to i64
  %t578 = mul i64 1, %t577
  %t579 = mul i64 %t576, %t578
  %t580 = add i64 %t574, %t579
  %t581 = getelementptr i32, ptr %t0, i64 %t580
  %t582 = load i32, ptr %t581
  %t583 = load i32, ptr %t18
  %t584 = sext i32 %t583 to i64
  %t585 = sub i64 %t584, 1
  %t586 = mul i64 %t585, 1
  %t587 = add i64 0, %t586
  %t588 = sext i32 16 to i64
  %t589 = sub i64 %t588, 1
  %t590 = sext i32 31 to i64
  %t591 = mul i64 1, %t590
  %t592 = mul i64 %t589, %t591
  %t593 = add i64 %t587, %t592
  %t594 = getelementptr i32, ptr %t0, i64 %t593
  %t595 = load i32, ptr %t18
  %t596 = sext i32 %t595 to i64
  %t597 = sub i64 %t596, 1
  %t598 = mul i64 %t597, 1
  %t599 = add i64 0, %t598
  %t600 = sext i32 16 to i64
  %t601 = sub i64 %t600, 1
  %t602 = sext i32 31 to i64
  %t603 = mul i64 1, %t602
  %t604 = mul i64 %t601, %t603
  %t605 = add i64 %t599, %t604
  %t606 = getelementptr i32, ptr %t0, i64 %t605
  %t607 = load i32, ptr %t606
  %t608 = load i32, ptr %t18
  %t609 = sext i32 %t608 to i64
  %t610 = sub i64 %t609, 1
  %t611 = mul i64 %t610, 1
  %t612 = add i64 0, %t611
  %t613 = sext i32 17 to i64
  %t614 = sub i64 %t613, 1
  %t615 = sext i32 31 to i64
  %t616 = mul i64 1, %t615
  %t617 = mul i64 %t614, %t616
  %t618 = add i64 %t612, %t617
  %t619 = getelementptr i32, ptr %t0, i64 %t618
  %t620 = load i32, ptr %t18
  %t621 = sext i32 %t620 to i64
  %t622 = sub i64 %t621, 1
  %t623 = mul i64 %t622, 1
  %t624 = add i64 0, %t623
  %t625 = sext i32 17 to i64
  %t626 = sub i64 %t625, 1
  %t627 = sext i32 31 to i64
  %t628 = mul i64 1, %t627
  %t629 = mul i64 %t626, %t628
  %t630 = add i64 %t624, %t629
  %t631 = getelementptr i32, ptr %t0, i64 %t630
  %t632 = load i32, ptr %t631
  %t633 = load i32, ptr %t18
  %t634 = sext i32 %t633 to i64
  %t635 = sub i64 %t634, 1
  %t636 = mul i64 %t635, 1
  %t637 = add i64 0, %t636
  %t638 = sext i32 18 to i64
  %t639 = sub i64 %t638, 1
  %t640 = sext i32 31 to i64
  %t641 = mul i64 1, %t640
  %t642 = mul i64 %t639, %t641
  %t643 = add i64 %t637, %t642
  %t644 = getelementptr i32, ptr %t0, i64 %t643
  %t645 = load i32, ptr %t18
  %t646 = sext i32 %t645 to i64
  %t647 = sub i64 %t646, 1
  %t648 = mul i64 %t647, 1
  %t649 = add i64 0, %t648
  %t650 = sext i32 18 to i64
  %t651 = sub i64 %t650, 1
  %t652 = sext i32 31 to i64
  %t653 = mul i64 1, %t652
  %t654 = mul i64 %t651, %t653
  %t655 = add i64 %t649, %t654
  %t656 = getelementptr i32, ptr %t0, i64 %t655
  %t657 = load i32, ptr %t656
  %t658 = load i32, ptr %t18
  %t659 = sext i32 %t658 to i64
  %t660 = sub i64 %t659, 1
  %t661 = mul i64 %t660, 1
  %t662 = add i64 0, %t661
  %t663 = sext i32 19 to i64
  %t664 = sub i64 %t663, 1
  %t665 = sext i32 31 to i64
  %t666 = mul i64 1, %t665
  %t667 = mul i64 %t664, %t666
  %t668 = add i64 %t662, %t667
  %t669 = getelementptr i32, ptr %t0, i64 %t668
  %t670 = load i32, ptr %t18
  %t671 = sext i32 %t670 to i64
  %t672 = sub i64 %t671, 1
  %t673 = mul i64 %t672, 1
  %t674 = add i64 0, %t673
  %t675 = sext i32 19 to i64
  %t676 = sub i64 %t675, 1
  %t677 = sext i32 31 to i64
  %t678 = mul i64 1, %t677
  %t679 = mul i64 %t676, %t678
  %t680 = add i64 %t674, %t679
  %t681 = getelementptr i32, ptr %t0, i64 %t680
  %t682 = load i32, ptr %t681
  %t683 = load i32, ptr %t18
  %t684 = sext i32 %t683 to i64
  %t685 = sub i64 %t684, 1
  %t686 = mul i64 %t685, 1
  %t687 = add i64 0, %t686
  %t688 = sext i32 20 to i64
  %t689 = sub i64 %t688, 1
  %t690 = sext i32 31 to i64
  %t691 = mul i64 1, %t690
  %t692 = mul i64 %t689, %t691
  %t693 = add i64 %t687, %t692
  %t694 = getelementptr i32, ptr %t0, i64 %t693
  %t695 = load i32, ptr %t18
  %t696 = sext i32 %t695 to i64
  %t697 = sub i64 %t696, 1
  %t698 = mul i64 %t697, 1
  %t699 = add i64 0, %t698
  %t700 = sext i32 20 to i64
  %t701 = sub i64 %t700, 1
  %t702 = sext i32 31 to i64
  %t703 = mul i64 1, %t702
  %t704 = mul i64 %t701, %t703
  %t705 = add i64 %t699, %t704
  %t706 = getelementptr i32, ptr %t0, i64 %t705
  %t707 = load i32, ptr %t706
  %t708 = getelementptr [84 x i8], ptr @str10, i32 0, i32 0
  %t709 = alloca i32, i32 27
  %t710 = getelementptr i32, ptr %t709, i32 0
  store i32 %t201, ptr %t710
  %t711 = getelementptr i32, ptr %t709, i32 1
  store i32 %t202, ptr %t711
  %t712 = getelementptr i32, ptr %t709, i32 2
  store i32 %t203, ptr %t712
  %t713 = getelementptr i32, ptr %t709, i32 3
  store i32 %t204, ptr %t713
  %t714 = getelementptr i32, ptr %t709, i32 4
  store i32 %t205, ptr %t714
  %t715 = getelementptr i32, ptr %t709, i32 5
  store i32 %t206, ptr %t715
  %t716 = getelementptr i32, ptr %t709, i32 6
  store i32 %t207, ptr %t716
  %t717 = getelementptr i32, ptr %t709, i32 7
  store i32 %t232, ptr %t717
  %t718 = getelementptr i32, ptr %t709, i32 8
  store i32 %t257, ptr %t718
  %t719 = getelementptr i32, ptr %t709, i32 9
  store i32 %t282, ptr %t719
  %t720 = getelementptr i32, ptr %t709, i32 10
  store i32 %t307, ptr %t720
  %t721 = getelementptr i32, ptr %t709, i32 11
  store i32 %t332, ptr %t721
  %t722 = getelementptr i32, ptr %t709, i32 12
  store i32 %t357, ptr %t722
  %t723 = getelementptr i32, ptr %t709, i32 13
  store i32 %t382, ptr %t723
  %t724 = getelementptr i32, ptr %t709, i32 14
  store i32 %t407, ptr %t724
  %t725 = getelementptr i32, ptr %t709, i32 15
  store i32 %t432, ptr %t725
  %t726 = getelementptr i32, ptr %t709, i32 16
  store i32 %t457, ptr %t726
  %t727 = getelementptr i32, ptr %t709, i32 17
  store i32 %t482, ptr %t727
  %t728 = getelementptr i32, ptr %t709, i32 18
  store i32 %t507, ptr %t728
  %t729 = getelementptr i32, ptr %t709, i32 19
  store i32 %t532, ptr %t729
  %t730 = getelementptr i32, ptr %t709, i32 20
  store i32 %t557, ptr %t730
  %t731 = getelementptr i32, ptr %t709, i32 21
  store i32 %t582, ptr %t731
  %t732 = getelementptr i32, ptr %t709, i32 22
  store i32 %t607, ptr %t732
  %t733 = getelementptr i32, ptr %t709, i32 23
  store i32 %t632, ptr %t733
  %t734 = getelementptr i32, ptr %t709, i32 24
  store i32 %t657, ptr %t734
  %t735 = getelementptr i32, ptr %t709, i32 25
  store i32 %t682, ptr %t735
  %t736 = getelementptr i32, ptr %t709, i32 26
  store i32 %t707, ptr %t736
  %t737 = alloca ptr, i32 27
  %t738 = getelementptr ptr, ptr %t737, i32 0
  store ptr %t710, ptr %t738
  %t739 = getelementptr ptr, ptr %t737, i32 1
  store ptr %t711, ptr %t739
  %t740 = getelementptr ptr, ptr %t737, i32 2
  store ptr %t712, ptr %t740
  %t741 = getelementptr ptr, ptr %t737, i32 3
  store ptr %t713, ptr %t741
  %t742 = getelementptr ptr, ptr %t737, i32 4
  store ptr %t714, ptr %t742
  %t743 = getelementptr ptr, ptr %t737, i32 5
  store ptr %t715, ptr %t743
  %t744 = getelementptr ptr, ptr %t737, i32 6
  store ptr %t716, ptr %t744
  %t745 = getelementptr ptr, ptr %t737, i32 7
  store ptr %t717, ptr %t745
  %t746 = getelementptr ptr, ptr %t737, i32 8
  store ptr %t718, ptr %t746
  %t747 = getelementptr ptr, ptr %t737, i32 9
  store ptr %t719, ptr %t747
  %t748 = getelementptr ptr, ptr %t737, i32 10
  store ptr %t720, ptr %t748
  %t749 = getelementptr ptr, ptr %t737, i32 11
  store ptr %t721, ptr %t749
  %t750 = getelementptr ptr, ptr %t737, i32 12
  store ptr %t722, ptr %t750
  %t751 = getelementptr ptr, ptr %t737, i32 13
  store ptr %t723, ptr %t751
  %t752 = getelementptr ptr, ptr %t737, i32 14
  store ptr %t724, ptr %t752
  %t753 = getelementptr ptr, ptr %t737, i32 15
  store ptr %t725, ptr %t753
  %t754 = getelementptr ptr, ptr %t737, i32 16
  store ptr %t726, ptr %t754
  %t755 = getelementptr ptr, ptr %t737, i32 17
  store ptr %t727, ptr %t755
  %t756 = getelementptr ptr, ptr %t737, i32 18
  store ptr %t728, ptr %t756
  %t757 = getelementptr ptr, ptr %t737, i32 19
  store ptr %t729, ptr %t757
  %t758 = getelementptr ptr, ptr %t737, i32 20
  store ptr %t730, ptr %t758
  %t759 = getelementptr ptr, ptr %t737, i32 21
  store ptr %t731, ptr %t759
  %t760 = getelementptr ptr, ptr %t737, i32 22
  store ptr %t732, ptr %t760
  %t761 = getelementptr ptr, ptr %t737, i32 23
  store ptr %t733, ptr %t761
  %t762 = getelementptr ptr, ptr %t737, i32 24
  store ptr %t734, ptr %t762
  %t763 = getelementptr ptr, ptr %t737, i32 25
  store ptr %t735, ptr %t763
  %t764 = getelementptr ptr, ptr %t737, i32 26
  store ptr %t736, ptr %t764
  %t765 = getelementptr [28 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t200, ptr %t708, ptr %t737, ptr %t765, i32 27, i32 0)
  store i32 21, ptr %t19
  br label %bb54
bb54:
  store i32 2, ptr %t21
  br label %L1149
L1148:
  %t766 = load i32, ptr %t11
  %t767 = load i32, ptr %t12
  %t768 = load i32, ptr %t13
  %t769 = load i32, ptr %t14
  %t770 = load i32, ptr %t18
  %t771 = load i32, ptr %t15
  %t772 = load i32, ptr %t16
  %t773 = load i32, ptr %t17
  %t774 = load i32, ptr %t18
  %t775 = sext i32 %t774 to i64
  %t776 = sub i64 %t775, 1
  %t777 = mul i64 %t776, 1
  %t778 = add i64 0, %t777
  %t779 = sext i32 1 to i64
  %t780 = sub i64 %t779, 1
  %t781 = sext i32 31 to i64
  %t782 = mul i64 1, %t781
  %t783 = mul i64 %t780, %t782
  %t784 = add i64 %t778, %t783
  %t785 = sext i32 1 to i64
  %t786 = sub i64 %t785, 1
  %t787 = sext i32 31 to i64
  %t788 = mul i64 1, %t787
  %t789 = sext i32 10 to i64
  %t790 = mul i64 %t788, %t789
  %t791 = mul i64 %t786, %t790
  %t792 = add i64 %t784, %t791
  %t793 = getelementptr i32, ptr %t1, i64 %t792
  %t794 = load i32, ptr %t18
  %t795 = sext i32 %t794 to i64
  %t796 = sub i64 %t795, 1
  %t797 = mul i64 %t796, 1
  %t798 = add i64 0, %t797
  %t799 = sext i32 1 to i64
  %t800 = sub i64 %t799, 1
  %t801 = sext i32 31 to i64
  %t802 = mul i64 1, %t801
  %t803 = mul i64 %t800, %t802
  %t804 = add i64 %t798, %t803
  %t805 = sext i32 1 to i64
  %t806 = sub i64 %t805, 1
  %t807 = sext i32 31 to i64
  %t808 = mul i64 1, %t807
  %t809 = sext i32 10 to i64
  %t810 = mul i64 %t808, %t809
  %t811 = mul i64 %t806, %t810
  %t812 = add i64 %t804, %t811
  %t813 = getelementptr i32, ptr %t1, i64 %t812
  %t814 = load i32, ptr %t813
  %t815 = load i32, ptr %t18
  %t816 = sext i32 %t815 to i64
  %t817 = sub i64 %t816, 1
  %t818 = mul i64 %t817, 1
  %t819 = add i64 0, %t818
  %t820 = sext i32 1 to i64
  %t821 = sub i64 %t820, 1
  %t822 = sext i32 31 to i64
  %t823 = mul i64 1, %t822
  %t824 = mul i64 %t821, %t823
  %t825 = add i64 %t819, %t824
  %t826 = sext i32 2 to i64
  %t827 = sub i64 %t826, 1
  %t828 = sext i32 31 to i64
  %t829 = mul i64 1, %t828
  %t830 = sext i32 10 to i64
  %t831 = mul i64 %t829, %t830
  %t832 = mul i64 %t827, %t831
  %t833 = add i64 %t825, %t832
  %t834 = getelementptr i32, ptr %t1, i64 %t833
  %t835 = load i32, ptr %t18
  %t836 = sext i32 %t835 to i64
  %t837 = sub i64 %t836, 1
  %t838 = mul i64 %t837, 1
  %t839 = add i64 0, %t838
  %t840 = sext i32 1 to i64
  %t841 = sub i64 %t840, 1
  %t842 = sext i32 31 to i64
  %t843 = mul i64 1, %t842
  %t844 = mul i64 %t841, %t843
  %t845 = add i64 %t839, %t844
  %t846 = sext i32 2 to i64
  %t847 = sub i64 %t846, 1
  %t848 = sext i32 31 to i64
  %t849 = mul i64 1, %t848
  %t850 = sext i32 10 to i64
  %t851 = mul i64 %t849, %t850
  %t852 = mul i64 %t847, %t851
  %t853 = add i64 %t845, %t852
  %t854 = getelementptr i32, ptr %t1, i64 %t853
  %t855 = load i32, ptr %t854
  %t856 = load i32, ptr %t18
  %t857 = sext i32 %t856 to i64
  %t858 = sub i64 %t857, 1
  %t859 = mul i64 %t858, 1
  %t860 = add i64 0, %t859
  %t861 = sext i32 2 to i64
  %t862 = sub i64 %t861, 1
  %t863 = sext i32 31 to i64
  %t864 = mul i64 1, %t863
  %t865 = mul i64 %t862, %t864
  %t866 = add i64 %t860, %t865
  %t867 = sext i32 1 to i64
  %t868 = sub i64 %t867, 1
  %t869 = sext i32 31 to i64
  %t870 = mul i64 1, %t869
  %t871 = sext i32 10 to i64
  %t872 = mul i64 %t870, %t871
  %t873 = mul i64 %t868, %t872
  %t874 = add i64 %t866, %t873
  %t875 = getelementptr i32, ptr %t1, i64 %t874
  %t876 = load i32, ptr %t18
  %t877 = sext i32 %t876 to i64
  %t878 = sub i64 %t877, 1
  %t879 = mul i64 %t878, 1
  %t880 = add i64 0, %t879
  %t881 = sext i32 2 to i64
  %t882 = sub i64 %t881, 1
  %t883 = sext i32 31 to i64
  %t884 = mul i64 1, %t883
  %t885 = mul i64 %t882, %t884
  %t886 = add i64 %t880, %t885
  %t887 = sext i32 1 to i64
  %t888 = sub i64 %t887, 1
  %t889 = sext i32 31 to i64
  %t890 = mul i64 1, %t889
  %t891 = sext i32 10 to i64
  %t892 = mul i64 %t890, %t891
  %t893 = mul i64 %t888, %t892
  %t894 = add i64 %t886, %t893
  %t895 = getelementptr i32, ptr %t1, i64 %t894
  %t896 = load i32, ptr %t895
  %t897 = load i32, ptr %t18
  %t898 = sext i32 %t897 to i64
  %t899 = sub i64 %t898, 1
  %t900 = mul i64 %t899, 1
  %t901 = add i64 0, %t900
  %t902 = sext i32 2 to i64
  %t903 = sub i64 %t902, 1
  %t904 = sext i32 31 to i64
  %t905 = mul i64 1, %t904
  %t906 = mul i64 %t903, %t905
  %t907 = add i64 %t901, %t906
  %t908 = sext i32 2 to i64
  %t909 = sub i64 %t908, 1
  %t910 = sext i32 31 to i64
  %t911 = mul i64 1, %t910
  %t912 = sext i32 10 to i64
  %t913 = mul i64 %t911, %t912
  %t914 = mul i64 %t909, %t913
  %t915 = add i64 %t907, %t914
  %t916 = getelementptr i32, ptr %t1, i64 %t915
  %t917 = load i32, ptr %t18
  %t918 = sext i32 %t917 to i64
  %t919 = sub i64 %t918, 1
  %t920 = mul i64 %t919, 1
  %t921 = add i64 0, %t920
  %t922 = sext i32 2 to i64
  %t923 = sub i64 %t922, 1
  %t924 = sext i32 31 to i64
  %t925 = mul i64 1, %t924
  %t926 = mul i64 %t923, %t925
  %t927 = add i64 %t921, %t926
  %t928 = sext i32 2 to i64
  %t929 = sub i64 %t928, 1
  %t930 = sext i32 31 to i64
  %t931 = mul i64 1, %t930
  %t932 = sext i32 10 to i64
  %t933 = mul i64 %t931, %t932
  %t934 = mul i64 %t929, %t933
  %t935 = add i64 %t927, %t934
  %t936 = getelementptr i32, ptr %t1, i64 %t935
  %t937 = load i32, ptr %t936
  %t938 = load i32, ptr %t18
  %t939 = sext i32 %t938 to i64
  %t940 = sub i64 %t939, 1
  %t941 = mul i64 %t940, 1
  %t942 = add i64 0, %t941
  %t943 = sext i32 3 to i64
  %t944 = sub i64 %t943, 1
  %t945 = sext i32 31 to i64
  %t946 = mul i64 1, %t945
  %t947 = mul i64 %t944, %t946
  %t948 = add i64 %t942, %t947
  %t949 = sext i32 1 to i64
  %t950 = sub i64 %t949, 1
  %t951 = sext i32 31 to i64
  %t952 = mul i64 1, %t951
  %t953 = sext i32 10 to i64
  %t954 = mul i64 %t952, %t953
  %t955 = mul i64 %t950, %t954
  %t956 = add i64 %t948, %t955
  %t957 = getelementptr i32, ptr %t1, i64 %t956
  %t958 = load i32, ptr %t18
  %t959 = sext i32 %t958 to i64
  %t960 = sub i64 %t959, 1
  %t961 = mul i64 %t960, 1
  %t962 = add i64 0, %t961
  %t963 = sext i32 3 to i64
  %t964 = sub i64 %t963, 1
  %t965 = sext i32 31 to i64
  %t966 = mul i64 1, %t965
  %t967 = mul i64 %t964, %t966
  %t968 = add i64 %t962, %t967
  %t969 = sext i32 1 to i64
  %t970 = sub i64 %t969, 1
  %t971 = sext i32 31 to i64
  %t972 = mul i64 1, %t971
  %t973 = sext i32 10 to i64
  %t974 = mul i64 %t972, %t973
  %t975 = mul i64 %t970, %t974
  %t976 = add i64 %t968, %t975
  %t977 = getelementptr i32, ptr %t1, i64 %t976
  %t978 = load i32, ptr %t977
  %t979 = load i32, ptr %t18
  %t980 = sext i32 %t979 to i64
  %t981 = sub i64 %t980, 1
  %t982 = mul i64 %t981, 1
  %t983 = add i64 0, %t982
  %t984 = sext i32 3 to i64
  %t985 = sub i64 %t984, 1
  %t986 = sext i32 31 to i64
  %t987 = mul i64 1, %t986
  %t988 = mul i64 %t985, %t987
  %t989 = add i64 %t983, %t988
  %t990 = sext i32 2 to i64
  %t991 = sub i64 %t990, 1
  %t992 = sext i32 31 to i64
  %t993 = mul i64 1, %t992
  %t994 = sext i32 10 to i64
  %t995 = mul i64 %t993, %t994
  %t996 = mul i64 %t991, %t995
  %t997 = add i64 %t989, %t996
  %t998 = getelementptr i32, ptr %t1, i64 %t997
  %t999 = load i32, ptr %t18
  %t1000 = sext i32 %t999 to i64
  %t1001 = sub i64 %t1000, 1
  %t1002 = mul i64 %t1001, 1
  %t1003 = add i64 0, %t1002
  %t1004 = sext i32 3 to i64
  %t1005 = sub i64 %t1004, 1
  %t1006 = sext i32 31 to i64
  %t1007 = mul i64 1, %t1006
  %t1008 = mul i64 %t1005, %t1007
  %t1009 = add i64 %t1003, %t1008
  %t1010 = sext i32 2 to i64
  %t1011 = sub i64 %t1010, 1
  %t1012 = sext i32 31 to i64
  %t1013 = mul i64 1, %t1012
  %t1014 = sext i32 10 to i64
  %t1015 = mul i64 %t1013, %t1014
  %t1016 = mul i64 %t1011, %t1015
  %t1017 = add i64 %t1009, %t1016
  %t1018 = getelementptr i32, ptr %t1, i64 %t1017
  %t1019 = load i32, ptr %t1018
  %t1020 = load i32, ptr %t18
  %t1021 = sext i32 %t1020 to i64
  %t1022 = sub i64 %t1021, 1
  %t1023 = mul i64 %t1022, 1
  %t1024 = add i64 0, %t1023
  %t1025 = sext i32 4 to i64
  %t1026 = sub i64 %t1025, 1
  %t1027 = sext i32 31 to i64
  %t1028 = mul i64 1, %t1027
  %t1029 = mul i64 %t1026, %t1028
  %t1030 = add i64 %t1024, %t1029
  %t1031 = sext i32 1 to i64
  %t1032 = sub i64 %t1031, 1
  %t1033 = sext i32 31 to i64
  %t1034 = mul i64 1, %t1033
  %t1035 = sext i32 10 to i64
  %t1036 = mul i64 %t1034, %t1035
  %t1037 = mul i64 %t1032, %t1036
  %t1038 = add i64 %t1030, %t1037
  %t1039 = getelementptr i32, ptr %t1, i64 %t1038
  %t1040 = load i32, ptr %t18
  %t1041 = sext i32 %t1040 to i64
  %t1042 = sub i64 %t1041, 1
  %t1043 = mul i64 %t1042, 1
  %t1044 = add i64 0, %t1043
  %t1045 = sext i32 4 to i64
  %t1046 = sub i64 %t1045, 1
  %t1047 = sext i32 31 to i64
  %t1048 = mul i64 1, %t1047
  %t1049 = mul i64 %t1046, %t1048
  %t1050 = add i64 %t1044, %t1049
  %t1051 = sext i32 1 to i64
  %t1052 = sub i64 %t1051, 1
  %t1053 = sext i32 31 to i64
  %t1054 = mul i64 1, %t1053
  %t1055 = sext i32 10 to i64
  %t1056 = mul i64 %t1054, %t1055
  %t1057 = mul i64 %t1052, %t1056
  %t1058 = add i64 %t1050, %t1057
  %t1059 = getelementptr i32, ptr %t1, i64 %t1058
  %t1060 = load i32, ptr %t1059
  %t1061 = load i32, ptr %t18
  %t1062 = sext i32 %t1061 to i64
  %t1063 = sub i64 %t1062, 1
  %t1064 = mul i64 %t1063, 1
  %t1065 = add i64 0, %t1064
  %t1066 = sext i32 4 to i64
  %t1067 = sub i64 %t1066, 1
  %t1068 = sext i32 31 to i64
  %t1069 = mul i64 1, %t1068
  %t1070 = mul i64 %t1067, %t1069
  %t1071 = add i64 %t1065, %t1070
  %t1072 = sext i32 2 to i64
  %t1073 = sub i64 %t1072, 1
  %t1074 = sext i32 31 to i64
  %t1075 = mul i64 1, %t1074
  %t1076 = sext i32 10 to i64
  %t1077 = mul i64 %t1075, %t1076
  %t1078 = mul i64 %t1073, %t1077
  %t1079 = add i64 %t1071, %t1078
  %t1080 = getelementptr i32, ptr %t1, i64 %t1079
  %t1081 = load i32, ptr %t18
  %t1082 = sext i32 %t1081 to i64
  %t1083 = sub i64 %t1082, 1
  %t1084 = mul i64 %t1083, 1
  %t1085 = add i64 0, %t1084
  %t1086 = sext i32 4 to i64
  %t1087 = sub i64 %t1086, 1
  %t1088 = sext i32 31 to i64
  %t1089 = mul i64 1, %t1088
  %t1090 = mul i64 %t1087, %t1089
  %t1091 = add i64 %t1085, %t1090
  %t1092 = sext i32 2 to i64
  %t1093 = sub i64 %t1092, 1
  %t1094 = sext i32 31 to i64
  %t1095 = mul i64 1, %t1094
  %t1096 = sext i32 10 to i64
  %t1097 = mul i64 %t1095, %t1096
  %t1098 = mul i64 %t1093, %t1097
  %t1099 = add i64 %t1091, %t1098
  %t1100 = getelementptr i32, ptr %t1, i64 %t1099
  %t1101 = load i32, ptr %t1100
  %t1102 = load i32, ptr %t18
  %t1103 = sext i32 %t1102 to i64
  %t1104 = sub i64 %t1103, 1
  %t1105 = mul i64 %t1104, 1
  %t1106 = add i64 0, %t1105
  %t1107 = sext i32 5 to i64
  %t1108 = sub i64 %t1107, 1
  %t1109 = sext i32 31 to i64
  %t1110 = mul i64 1, %t1109
  %t1111 = mul i64 %t1108, %t1110
  %t1112 = add i64 %t1106, %t1111
  %t1113 = sext i32 1 to i64
  %t1114 = sub i64 %t1113, 1
  %t1115 = sext i32 31 to i64
  %t1116 = mul i64 1, %t1115
  %t1117 = sext i32 10 to i64
  %t1118 = mul i64 %t1116, %t1117
  %t1119 = mul i64 %t1114, %t1118
  %t1120 = add i64 %t1112, %t1119
  %t1121 = getelementptr i32, ptr %t1, i64 %t1120
  %t1122 = load i32, ptr %t18
  %t1123 = sext i32 %t1122 to i64
  %t1124 = sub i64 %t1123, 1
  %t1125 = mul i64 %t1124, 1
  %t1126 = add i64 0, %t1125
  %t1127 = sext i32 5 to i64
  %t1128 = sub i64 %t1127, 1
  %t1129 = sext i32 31 to i64
  %t1130 = mul i64 1, %t1129
  %t1131 = mul i64 %t1128, %t1130
  %t1132 = add i64 %t1126, %t1131
  %t1133 = sext i32 1 to i64
  %t1134 = sub i64 %t1133, 1
  %t1135 = sext i32 31 to i64
  %t1136 = mul i64 1, %t1135
  %t1137 = sext i32 10 to i64
  %t1138 = mul i64 %t1136, %t1137
  %t1139 = mul i64 %t1134, %t1138
  %t1140 = add i64 %t1132, %t1139
  %t1141 = getelementptr i32, ptr %t1, i64 %t1140
  %t1142 = load i32, ptr %t1141
  %t1143 = load i32, ptr %t18
  %t1144 = sext i32 %t1143 to i64
  %t1145 = sub i64 %t1144, 1
  %t1146 = mul i64 %t1145, 1
  %t1147 = add i64 0, %t1146
  %t1148 = sext i32 5 to i64
  %t1149 = sub i64 %t1148, 1
  %t1150 = sext i32 31 to i64
  %t1151 = mul i64 1, %t1150
  %t1152 = mul i64 %t1149, %t1151
  %t1153 = add i64 %t1147, %t1152
  %t1154 = sext i32 2 to i64
  %t1155 = sub i64 %t1154, 1
  %t1156 = sext i32 31 to i64
  %t1157 = mul i64 1, %t1156
  %t1158 = sext i32 10 to i64
  %t1159 = mul i64 %t1157, %t1158
  %t1160 = mul i64 %t1155, %t1159
  %t1161 = add i64 %t1153, %t1160
  %t1162 = getelementptr i32, ptr %t1, i64 %t1161
  %t1163 = load i32, ptr %t18
  %t1164 = sext i32 %t1163 to i64
  %t1165 = sub i64 %t1164, 1
  %t1166 = mul i64 %t1165, 1
  %t1167 = add i64 0, %t1166
  %t1168 = sext i32 5 to i64
  %t1169 = sub i64 %t1168, 1
  %t1170 = sext i32 31 to i64
  %t1171 = mul i64 1, %t1170
  %t1172 = mul i64 %t1169, %t1171
  %t1173 = add i64 %t1167, %t1172
  %t1174 = sext i32 2 to i64
  %t1175 = sub i64 %t1174, 1
  %t1176 = sext i32 31 to i64
  %t1177 = mul i64 1, %t1176
  %t1178 = sext i32 10 to i64
  %t1179 = mul i64 %t1177, %t1178
  %t1180 = mul i64 %t1175, %t1179
  %t1181 = add i64 %t1173, %t1180
  %t1182 = getelementptr i32, ptr %t1, i64 %t1181
  %t1183 = load i32, ptr %t1182
  %t1184 = load i32, ptr %t18
  %t1185 = sext i32 %t1184 to i64
  %t1186 = sub i64 %t1185, 1
  %t1187 = mul i64 %t1186, 1
  %t1188 = add i64 0, %t1187
  %t1189 = sext i32 6 to i64
  %t1190 = sub i64 %t1189, 1
  %t1191 = sext i32 31 to i64
  %t1192 = mul i64 1, %t1191
  %t1193 = mul i64 %t1190, %t1192
  %t1194 = add i64 %t1188, %t1193
  %t1195 = sext i32 1 to i64
  %t1196 = sub i64 %t1195, 1
  %t1197 = sext i32 31 to i64
  %t1198 = mul i64 1, %t1197
  %t1199 = sext i32 10 to i64
  %t1200 = mul i64 %t1198, %t1199
  %t1201 = mul i64 %t1196, %t1200
  %t1202 = add i64 %t1194, %t1201
  %t1203 = getelementptr i32, ptr %t1, i64 %t1202
  %t1204 = load i32, ptr %t18
  %t1205 = sext i32 %t1204 to i64
  %t1206 = sub i64 %t1205, 1
  %t1207 = mul i64 %t1206, 1
  %t1208 = add i64 0, %t1207
  %t1209 = sext i32 6 to i64
  %t1210 = sub i64 %t1209, 1
  %t1211 = sext i32 31 to i64
  %t1212 = mul i64 1, %t1211
  %t1213 = mul i64 %t1210, %t1212
  %t1214 = add i64 %t1208, %t1213
  %t1215 = sext i32 1 to i64
  %t1216 = sub i64 %t1215, 1
  %t1217 = sext i32 31 to i64
  %t1218 = mul i64 1, %t1217
  %t1219 = sext i32 10 to i64
  %t1220 = mul i64 %t1218, %t1219
  %t1221 = mul i64 %t1216, %t1220
  %t1222 = add i64 %t1214, %t1221
  %t1223 = getelementptr i32, ptr %t1, i64 %t1222
  %t1224 = load i32, ptr %t1223
  %t1225 = load i32, ptr %t18
  %t1226 = sext i32 %t1225 to i64
  %t1227 = sub i64 %t1226, 1
  %t1228 = mul i64 %t1227, 1
  %t1229 = add i64 0, %t1228
  %t1230 = sext i32 6 to i64
  %t1231 = sub i64 %t1230, 1
  %t1232 = sext i32 31 to i64
  %t1233 = mul i64 1, %t1232
  %t1234 = mul i64 %t1231, %t1233
  %t1235 = add i64 %t1229, %t1234
  %t1236 = sext i32 2 to i64
  %t1237 = sub i64 %t1236, 1
  %t1238 = sext i32 31 to i64
  %t1239 = mul i64 1, %t1238
  %t1240 = sext i32 10 to i64
  %t1241 = mul i64 %t1239, %t1240
  %t1242 = mul i64 %t1237, %t1241
  %t1243 = add i64 %t1235, %t1242
  %t1244 = getelementptr i32, ptr %t1, i64 %t1243
  %t1245 = load i32, ptr %t18
  %t1246 = sext i32 %t1245 to i64
  %t1247 = sub i64 %t1246, 1
  %t1248 = mul i64 %t1247, 1
  %t1249 = add i64 0, %t1248
  %t1250 = sext i32 6 to i64
  %t1251 = sub i64 %t1250, 1
  %t1252 = sext i32 31 to i64
  %t1253 = mul i64 1, %t1252
  %t1254 = mul i64 %t1251, %t1253
  %t1255 = add i64 %t1249, %t1254
  %t1256 = sext i32 2 to i64
  %t1257 = sub i64 %t1256, 1
  %t1258 = sext i32 31 to i64
  %t1259 = mul i64 1, %t1258
  %t1260 = sext i32 10 to i64
  %t1261 = mul i64 %t1259, %t1260
  %t1262 = mul i64 %t1257, %t1261
  %t1263 = add i64 %t1255, %t1262
  %t1264 = getelementptr i32, ptr %t1, i64 %t1263
  %t1265 = load i32, ptr %t1264
  %t1266 = load i32, ptr %t18
  %t1267 = sext i32 %t1266 to i64
  %t1268 = sub i64 %t1267, 1
  %t1269 = mul i64 %t1268, 1
  %t1270 = add i64 0, %t1269
  %t1271 = sext i32 7 to i64
  %t1272 = sub i64 %t1271, 1
  %t1273 = sext i32 31 to i64
  %t1274 = mul i64 1, %t1273
  %t1275 = mul i64 %t1272, %t1274
  %t1276 = add i64 %t1270, %t1275
  %t1277 = sext i32 1 to i64
  %t1278 = sub i64 %t1277, 1
  %t1279 = sext i32 31 to i64
  %t1280 = mul i64 1, %t1279
  %t1281 = sext i32 10 to i64
  %t1282 = mul i64 %t1280, %t1281
  %t1283 = mul i64 %t1278, %t1282
  %t1284 = add i64 %t1276, %t1283
  %t1285 = getelementptr i32, ptr %t1, i64 %t1284
  %t1286 = load i32, ptr %t18
  %t1287 = sext i32 %t1286 to i64
  %t1288 = sub i64 %t1287, 1
  %t1289 = mul i64 %t1288, 1
  %t1290 = add i64 0, %t1289
  %t1291 = sext i32 7 to i64
  %t1292 = sub i64 %t1291, 1
  %t1293 = sext i32 31 to i64
  %t1294 = mul i64 1, %t1293
  %t1295 = mul i64 %t1292, %t1294
  %t1296 = add i64 %t1290, %t1295
  %t1297 = sext i32 1 to i64
  %t1298 = sub i64 %t1297, 1
  %t1299 = sext i32 31 to i64
  %t1300 = mul i64 1, %t1299
  %t1301 = sext i32 10 to i64
  %t1302 = mul i64 %t1300, %t1301
  %t1303 = mul i64 %t1298, %t1302
  %t1304 = add i64 %t1296, %t1303
  %t1305 = getelementptr i32, ptr %t1, i64 %t1304
  %t1306 = load i32, ptr %t1305
  %t1307 = load i32, ptr %t18
  %t1308 = sext i32 %t1307 to i64
  %t1309 = sub i64 %t1308, 1
  %t1310 = mul i64 %t1309, 1
  %t1311 = add i64 0, %t1310
  %t1312 = sext i32 7 to i64
  %t1313 = sub i64 %t1312, 1
  %t1314 = sext i32 31 to i64
  %t1315 = mul i64 1, %t1314
  %t1316 = mul i64 %t1313, %t1315
  %t1317 = add i64 %t1311, %t1316
  %t1318 = sext i32 2 to i64
  %t1319 = sub i64 %t1318, 1
  %t1320 = sext i32 31 to i64
  %t1321 = mul i64 1, %t1320
  %t1322 = sext i32 10 to i64
  %t1323 = mul i64 %t1321, %t1322
  %t1324 = mul i64 %t1319, %t1323
  %t1325 = add i64 %t1317, %t1324
  %t1326 = getelementptr i32, ptr %t1, i64 %t1325
  %t1327 = load i32, ptr %t18
  %t1328 = sext i32 %t1327 to i64
  %t1329 = sub i64 %t1328, 1
  %t1330 = mul i64 %t1329, 1
  %t1331 = add i64 0, %t1330
  %t1332 = sext i32 7 to i64
  %t1333 = sub i64 %t1332, 1
  %t1334 = sext i32 31 to i64
  %t1335 = mul i64 1, %t1334
  %t1336 = mul i64 %t1333, %t1335
  %t1337 = add i64 %t1331, %t1336
  %t1338 = sext i32 2 to i64
  %t1339 = sub i64 %t1338, 1
  %t1340 = sext i32 31 to i64
  %t1341 = mul i64 1, %t1340
  %t1342 = sext i32 10 to i64
  %t1343 = mul i64 %t1341, %t1342
  %t1344 = mul i64 %t1339, %t1343
  %t1345 = add i64 %t1337, %t1344
  %t1346 = getelementptr i32, ptr %t1, i64 %t1345
  %t1347 = load i32, ptr %t1346
  %t1348 = load i32, ptr %t18
  %t1349 = sext i32 %t1348 to i64
  %t1350 = sub i64 %t1349, 1
  %t1351 = mul i64 %t1350, 1
  %t1352 = add i64 0, %t1351
  %t1353 = sext i32 8 to i64
  %t1354 = sub i64 %t1353, 1
  %t1355 = sext i32 31 to i64
  %t1356 = mul i64 1, %t1355
  %t1357 = mul i64 %t1354, %t1356
  %t1358 = add i64 %t1352, %t1357
  %t1359 = sext i32 1 to i64
  %t1360 = sub i64 %t1359, 1
  %t1361 = sext i32 31 to i64
  %t1362 = mul i64 1, %t1361
  %t1363 = sext i32 10 to i64
  %t1364 = mul i64 %t1362, %t1363
  %t1365 = mul i64 %t1360, %t1364
  %t1366 = add i64 %t1358, %t1365
  %t1367 = getelementptr i32, ptr %t1, i64 %t1366
  %t1368 = load i32, ptr %t18
  %t1369 = sext i32 %t1368 to i64
  %t1370 = sub i64 %t1369, 1
  %t1371 = mul i64 %t1370, 1
  %t1372 = add i64 0, %t1371
  %t1373 = sext i32 8 to i64
  %t1374 = sub i64 %t1373, 1
  %t1375 = sext i32 31 to i64
  %t1376 = mul i64 1, %t1375
  %t1377 = mul i64 %t1374, %t1376
  %t1378 = add i64 %t1372, %t1377
  %t1379 = sext i32 1 to i64
  %t1380 = sub i64 %t1379, 1
  %t1381 = sext i32 31 to i64
  %t1382 = mul i64 1, %t1381
  %t1383 = sext i32 10 to i64
  %t1384 = mul i64 %t1382, %t1383
  %t1385 = mul i64 %t1380, %t1384
  %t1386 = add i64 %t1378, %t1385
  %t1387 = getelementptr i32, ptr %t1, i64 %t1386
  %t1388 = load i32, ptr %t1387
  %t1389 = load i32, ptr %t18
  %t1390 = sext i32 %t1389 to i64
  %t1391 = sub i64 %t1390, 1
  %t1392 = mul i64 %t1391, 1
  %t1393 = add i64 0, %t1392
  %t1394 = sext i32 8 to i64
  %t1395 = sub i64 %t1394, 1
  %t1396 = sext i32 31 to i64
  %t1397 = mul i64 1, %t1396
  %t1398 = mul i64 %t1395, %t1397
  %t1399 = add i64 %t1393, %t1398
  %t1400 = sext i32 2 to i64
  %t1401 = sub i64 %t1400, 1
  %t1402 = sext i32 31 to i64
  %t1403 = mul i64 1, %t1402
  %t1404 = sext i32 10 to i64
  %t1405 = mul i64 %t1403, %t1404
  %t1406 = mul i64 %t1401, %t1405
  %t1407 = add i64 %t1399, %t1406
  %t1408 = getelementptr i32, ptr %t1, i64 %t1407
  %t1409 = load i32, ptr %t18
  %t1410 = sext i32 %t1409 to i64
  %t1411 = sub i64 %t1410, 1
  %t1412 = mul i64 %t1411, 1
  %t1413 = add i64 0, %t1412
  %t1414 = sext i32 8 to i64
  %t1415 = sub i64 %t1414, 1
  %t1416 = sext i32 31 to i64
  %t1417 = mul i64 1, %t1416
  %t1418 = mul i64 %t1415, %t1417
  %t1419 = add i64 %t1413, %t1418
  %t1420 = sext i32 2 to i64
  %t1421 = sub i64 %t1420, 1
  %t1422 = sext i32 31 to i64
  %t1423 = mul i64 1, %t1422
  %t1424 = sext i32 10 to i64
  %t1425 = mul i64 %t1423, %t1424
  %t1426 = mul i64 %t1421, %t1425
  %t1427 = add i64 %t1419, %t1426
  %t1428 = getelementptr i32, ptr %t1, i64 %t1427
  %t1429 = load i32, ptr %t1428
  %t1430 = load i32, ptr %t18
  %t1431 = sext i32 %t1430 to i64
  %t1432 = sub i64 %t1431, 1
  %t1433 = mul i64 %t1432, 1
  %t1434 = add i64 0, %t1433
  %t1435 = sext i32 9 to i64
  %t1436 = sub i64 %t1435, 1
  %t1437 = sext i32 31 to i64
  %t1438 = mul i64 1, %t1437
  %t1439 = mul i64 %t1436, %t1438
  %t1440 = add i64 %t1434, %t1439
  %t1441 = sext i32 1 to i64
  %t1442 = sub i64 %t1441, 1
  %t1443 = sext i32 31 to i64
  %t1444 = mul i64 1, %t1443
  %t1445 = sext i32 10 to i64
  %t1446 = mul i64 %t1444, %t1445
  %t1447 = mul i64 %t1442, %t1446
  %t1448 = add i64 %t1440, %t1447
  %t1449 = getelementptr i32, ptr %t1, i64 %t1448
  %t1450 = load i32, ptr %t18
  %t1451 = sext i32 %t1450 to i64
  %t1452 = sub i64 %t1451, 1
  %t1453 = mul i64 %t1452, 1
  %t1454 = add i64 0, %t1453
  %t1455 = sext i32 9 to i64
  %t1456 = sub i64 %t1455, 1
  %t1457 = sext i32 31 to i64
  %t1458 = mul i64 1, %t1457
  %t1459 = mul i64 %t1456, %t1458
  %t1460 = add i64 %t1454, %t1459
  %t1461 = sext i32 1 to i64
  %t1462 = sub i64 %t1461, 1
  %t1463 = sext i32 31 to i64
  %t1464 = mul i64 1, %t1463
  %t1465 = sext i32 10 to i64
  %t1466 = mul i64 %t1464, %t1465
  %t1467 = mul i64 %t1462, %t1466
  %t1468 = add i64 %t1460, %t1467
  %t1469 = getelementptr i32, ptr %t1, i64 %t1468
  %t1470 = load i32, ptr %t1469
  %t1471 = load i32, ptr %t18
  %t1472 = sext i32 %t1471 to i64
  %t1473 = sub i64 %t1472, 1
  %t1474 = mul i64 %t1473, 1
  %t1475 = add i64 0, %t1474
  %t1476 = sext i32 9 to i64
  %t1477 = sub i64 %t1476, 1
  %t1478 = sext i32 31 to i64
  %t1479 = mul i64 1, %t1478
  %t1480 = mul i64 %t1477, %t1479
  %t1481 = add i64 %t1475, %t1480
  %t1482 = sext i32 2 to i64
  %t1483 = sub i64 %t1482, 1
  %t1484 = sext i32 31 to i64
  %t1485 = mul i64 1, %t1484
  %t1486 = sext i32 10 to i64
  %t1487 = mul i64 %t1485, %t1486
  %t1488 = mul i64 %t1483, %t1487
  %t1489 = add i64 %t1481, %t1488
  %t1490 = getelementptr i32, ptr %t1, i64 %t1489
  %t1491 = load i32, ptr %t18
  %t1492 = sext i32 %t1491 to i64
  %t1493 = sub i64 %t1492, 1
  %t1494 = mul i64 %t1493, 1
  %t1495 = add i64 0, %t1494
  %t1496 = sext i32 9 to i64
  %t1497 = sub i64 %t1496, 1
  %t1498 = sext i32 31 to i64
  %t1499 = mul i64 1, %t1498
  %t1500 = mul i64 %t1497, %t1499
  %t1501 = add i64 %t1495, %t1500
  %t1502 = sext i32 2 to i64
  %t1503 = sub i64 %t1502, 1
  %t1504 = sext i32 31 to i64
  %t1505 = mul i64 1, %t1504
  %t1506 = sext i32 10 to i64
  %t1507 = mul i64 %t1505, %t1506
  %t1508 = mul i64 %t1503, %t1507
  %t1509 = add i64 %t1501, %t1508
  %t1510 = getelementptr i32, ptr %t1, i64 %t1509
  %t1511 = load i32, ptr %t1510
  %t1512 = load i32, ptr %t18
  %t1513 = sext i32 %t1512 to i64
  %t1514 = sub i64 %t1513, 1
  %t1515 = mul i64 %t1514, 1
  %t1516 = add i64 0, %t1515
  %t1517 = sext i32 10 to i64
  %t1518 = sub i64 %t1517, 1
  %t1519 = sext i32 31 to i64
  %t1520 = mul i64 1, %t1519
  %t1521 = mul i64 %t1518, %t1520
  %t1522 = add i64 %t1516, %t1521
  %t1523 = sext i32 1 to i64
  %t1524 = sub i64 %t1523, 1
  %t1525 = sext i32 31 to i64
  %t1526 = mul i64 1, %t1525
  %t1527 = sext i32 10 to i64
  %t1528 = mul i64 %t1526, %t1527
  %t1529 = mul i64 %t1524, %t1528
  %t1530 = add i64 %t1522, %t1529
  %t1531 = getelementptr i32, ptr %t1, i64 %t1530
  %t1532 = load i32, ptr %t18
  %t1533 = sext i32 %t1532 to i64
  %t1534 = sub i64 %t1533, 1
  %t1535 = mul i64 %t1534, 1
  %t1536 = add i64 0, %t1535
  %t1537 = sext i32 10 to i64
  %t1538 = sub i64 %t1537, 1
  %t1539 = sext i32 31 to i64
  %t1540 = mul i64 1, %t1539
  %t1541 = mul i64 %t1538, %t1540
  %t1542 = add i64 %t1536, %t1541
  %t1543 = sext i32 1 to i64
  %t1544 = sub i64 %t1543, 1
  %t1545 = sext i32 31 to i64
  %t1546 = mul i64 1, %t1545
  %t1547 = sext i32 10 to i64
  %t1548 = mul i64 %t1546, %t1547
  %t1549 = mul i64 %t1544, %t1548
  %t1550 = add i64 %t1542, %t1549
  %t1551 = getelementptr i32, ptr %t1, i64 %t1550
  %t1552 = load i32, ptr %t1551
  %t1553 = load i32, ptr %t18
  %t1554 = sext i32 %t1553 to i64
  %t1555 = sub i64 %t1554, 1
  %t1556 = mul i64 %t1555, 1
  %t1557 = add i64 0, %t1556
  %t1558 = sext i32 10 to i64
  %t1559 = sub i64 %t1558, 1
  %t1560 = sext i32 31 to i64
  %t1561 = mul i64 1, %t1560
  %t1562 = mul i64 %t1559, %t1561
  %t1563 = add i64 %t1557, %t1562
  %t1564 = sext i32 2 to i64
  %t1565 = sub i64 %t1564, 1
  %t1566 = sext i32 31 to i64
  %t1567 = mul i64 1, %t1566
  %t1568 = sext i32 10 to i64
  %t1569 = mul i64 %t1567, %t1568
  %t1570 = mul i64 %t1565, %t1569
  %t1571 = add i64 %t1563, %t1570
  %t1572 = getelementptr i32, ptr %t1, i64 %t1571
  %t1573 = load i32, ptr %t18
  %t1574 = sext i32 %t1573 to i64
  %t1575 = sub i64 %t1574, 1
  %t1576 = mul i64 %t1575, 1
  %t1577 = add i64 0, %t1576
  %t1578 = sext i32 10 to i64
  %t1579 = sub i64 %t1578, 1
  %t1580 = sext i32 31 to i64
  %t1581 = mul i64 1, %t1580
  %t1582 = mul i64 %t1579, %t1581
  %t1583 = add i64 %t1577, %t1582
  %t1584 = sext i32 2 to i64
  %t1585 = sub i64 %t1584, 1
  %t1586 = sext i32 31 to i64
  %t1587 = mul i64 1, %t1586
  %t1588 = sext i32 10 to i64
  %t1589 = mul i64 %t1587, %t1588
  %t1590 = mul i64 %t1585, %t1589
  %t1591 = add i64 %t1583, %t1590
  %t1592 = getelementptr i32, ptr %t1, i64 %t1591
  %t1593 = load i32, ptr %t1592
  %t1594 = getelementptr [89 x i8], ptr @str12, i32 0, i32 0
  %t1595 = alloca i32, i32 27
  %t1596 = getelementptr i32, ptr %t1595, i32 0
  store i32 %t767, ptr %t1596
  %t1597 = getelementptr i32, ptr %t1595, i32 1
  store i32 %t768, ptr %t1597
  %t1598 = getelementptr i32, ptr %t1595, i32 2
  store i32 %t769, ptr %t1598
  %t1599 = getelementptr i32, ptr %t1595, i32 3
  store i32 %t770, ptr %t1599
  %t1600 = getelementptr i32, ptr %t1595, i32 4
  store i32 %t771, ptr %t1600
  %t1601 = getelementptr i32, ptr %t1595, i32 5
  store i32 %t772, ptr %t1601
  %t1602 = getelementptr i32, ptr %t1595, i32 6
  store i32 %t773, ptr %t1602
  %t1603 = getelementptr i32, ptr %t1595, i32 7
  store i32 %t814, ptr %t1603
  %t1604 = getelementptr i32, ptr %t1595, i32 8
  store i32 %t855, ptr %t1604
  %t1605 = getelementptr i32, ptr %t1595, i32 9
  store i32 %t896, ptr %t1605
  %t1606 = getelementptr i32, ptr %t1595, i32 10
  store i32 %t937, ptr %t1606
  %t1607 = getelementptr i32, ptr %t1595, i32 11
  store i32 %t978, ptr %t1607
  %t1608 = getelementptr i32, ptr %t1595, i32 12
  store i32 %t1019, ptr %t1608
  %t1609 = getelementptr i32, ptr %t1595, i32 13
  store i32 %t1060, ptr %t1609
  %t1610 = getelementptr i32, ptr %t1595, i32 14
  store i32 %t1101, ptr %t1610
  %t1611 = getelementptr i32, ptr %t1595, i32 15
  store i32 %t1142, ptr %t1611
  %t1612 = getelementptr i32, ptr %t1595, i32 16
  store i32 %t1183, ptr %t1612
  %t1613 = getelementptr i32, ptr %t1595, i32 17
  store i32 %t1224, ptr %t1613
  %t1614 = getelementptr i32, ptr %t1595, i32 18
  store i32 %t1265, ptr %t1614
  %t1615 = getelementptr i32, ptr %t1595, i32 19
  store i32 %t1306, ptr %t1615
  %t1616 = getelementptr i32, ptr %t1595, i32 20
  store i32 %t1347, ptr %t1616
  %t1617 = getelementptr i32, ptr %t1595, i32 21
  store i32 %t1388, ptr %t1617
  %t1618 = getelementptr i32, ptr %t1595, i32 22
  store i32 %t1429, ptr %t1618
  %t1619 = getelementptr i32, ptr %t1595, i32 23
  store i32 %t1470, ptr %t1619
  %t1620 = getelementptr i32, ptr %t1595, i32 24
  store i32 %t1511, ptr %t1620
  %t1621 = getelementptr i32, ptr %t1595, i32 25
  store i32 %t1552, ptr %t1621
  %t1622 = getelementptr i32, ptr %t1595, i32 26
  store i32 %t1593, ptr %t1622
  %t1623 = alloca ptr, i32 27
  %t1624 = getelementptr ptr, ptr %t1623, i32 0
  store ptr %t1596, ptr %t1624
  %t1625 = getelementptr ptr, ptr %t1623, i32 1
  store ptr %t1597, ptr %t1625
  %t1626 = getelementptr ptr, ptr %t1623, i32 2
  store ptr %t1598, ptr %t1626
  %t1627 = getelementptr ptr, ptr %t1623, i32 3
  store ptr %t1599, ptr %t1627
  %t1628 = getelementptr ptr, ptr %t1623, i32 4
  store ptr %t1600, ptr %t1628
  %t1629 = getelementptr ptr, ptr %t1623, i32 5
  store ptr %t1601, ptr %t1629
  %t1630 = getelementptr ptr, ptr %t1623, i32 6
  store ptr %t1602, ptr %t1630
  %t1631 = getelementptr ptr, ptr %t1623, i32 7
  store ptr %t1603, ptr %t1631
  %t1632 = getelementptr ptr, ptr %t1623, i32 8
  store ptr %t1604, ptr %t1632
  %t1633 = getelementptr ptr, ptr %t1623, i32 9
  store ptr %t1605, ptr %t1633
  %t1634 = getelementptr ptr, ptr %t1623, i32 10
  store ptr %t1606, ptr %t1634
  %t1635 = getelementptr ptr, ptr %t1623, i32 11
  store ptr %t1607, ptr %t1635
  %t1636 = getelementptr ptr, ptr %t1623, i32 12
  store ptr %t1608, ptr %t1636
  %t1637 = getelementptr ptr, ptr %t1623, i32 13
  store ptr %t1609, ptr %t1637
  %t1638 = getelementptr ptr, ptr %t1623, i32 14
  store ptr %t1610, ptr %t1638
  %t1639 = getelementptr ptr, ptr %t1623, i32 15
  store ptr %t1611, ptr %t1639
  %t1640 = getelementptr ptr, ptr %t1623, i32 16
  store ptr %t1612, ptr %t1640
  %t1641 = getelementptr ptr, ptr %t1623, i32 17
  store ptr %t1613, ptr %t1641
  %t1642 = getelementptr ptr, ptr %t1623, i32 18
  store ptr %t1614, ptr %t1642
  %t1643 = getelementptr ptr, ptr %t1623, i32 19
  store ptr %t1615, ptr %t1643
  %t1644 = getelementptr ptr, ptr %t1623, i32 20
  store ptr %t1616, ptr %t1644
  %t1645 = getelementptr ptr, ptr %t1623, i32 21
  store ptr %t1617, ptr %t1645
  %t1646 = getelementptr ptr, ptr %t1623, i32 22
  store ptr %t1618, ptr %t1646
  %t1647 = getelementptr ptr, ptr %t1623, i32 23
  store ptr %t1619, ptr %t1647
  %t1648 = getelementptr ptr, ptr %t1623, i32 24
  store ptr %t1620, ptr %t1648
  %t1649 = getelementptr ptr, ptr %t1623, i32 25
  store ptr %t1621, ptr %t1649
  %t1650 = getelementptr ptr, ptr %t1623, i32 26
  store ptr %t1622, ptr %t1650
  %t1651 = getelementptr [28 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t766, ptr %t1594, ptr %t1623, ptr %t1651, i32 27, i32 0)
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 3, ptr %t20
  store i32 11, ptr %t19
  br label %bb57
bb57:
  store i32 1, ptr %t21
  br label %L1149
L1149:
  br label %do_inc53
do_inc53:
  %t1652 = load i32, ptr %t18
  %t1653 = add i32 %t1652, 1
  store i32 %t1653, ptr %t18
  %t192 = add i64 %t191, 1
  br label %do_test52
bb59:
  %t1654 = load i32, ptr %t6
  %t1655 = getelementptr [56 x i8], ptr @str13, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1654, ptr %t1655, ptr null, ptr null, i32 0, i32 0)
  br label %bb60
bb60:
  %t1656 = load i32, ptr %t11
  %t1657 = call i32 @col6forge_rewind(i32 %t1656)
  br label %bb61
bb61:
  store i32 114, ptr %t22
  store i32 1, ptr %t18
  %t1658 = load i32, ptr %t11
  %t1659 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1659, i32 199, i32 7)
  %t1660 = getelementptr i32, ptr %t2, i32 0
  %t1661 = getelementptr i32, ptr %t2, i32 1
  %t1662 = getelementptr i32, ptr %t2, i32 2
  %t1663 = getelementptr i32, ptr %t2, i32 3
  %t1664 = getelementptr i32, ptr %t2, i32 4
  %t1665 = getelementptr i32, ptr %t2, i32 5
  %t1666 = getelementptr i32, ptr %t2, i32 6
  %t1667 = getelementptr i32, ptr %t2, i32 7
  %t1668 = getelementptr i32, ptr %t2, i32 8
  %t1669 = getelementptr i32, ptr %t2, i32 9
  %t1670 = getelementptr i32, ptr %t2, i32 10
  %t1671 = getelementptr i32, ptr %t2, i32 11
  %t1672 = getelementptr i32, ptr %t2, i32 12
  %t1673 = getelementptr i32, ptr %t2, i32 13
  %t1674 = getelementptr i32, ptr %t2, i32 14
  %t1675 = getelementptr i32, ptr %t2, i32 15
  %t1676 = getelementptr i32, ptr %t2, i32 16
  %t1677 = getelementptr i32, ptr %t2, i32 17
  %t1678 = getelementptr i32, ptr %t2, i32 18
  %t1679 = getelementptr i32, ptr %t2, i32 19
  %t1680 = getelementptr i32, ptr %t2, i32 20
  %t1681 = getelementptr i32, ptr %t2, i32 21
  %t1682 = getelementptr i32, ptr %t2, i32 22
  %t1683 = getelementptr i32, ptr %t2, i32 23
  %t1684 = getelementptr i32, ptr %t2, i32 24
  %t1685 = getelementptr i32, ptr %t2, i32 25
  %t1686 = getelementptr i32, ptr %t2, i32 26
  %t1687 = getelementptr [83 x i8], ptr @str14, i32 0, i32 0
  %t1688 = alloca ptr, i32 27
  %t1689 = getelementptr ptr, ptr %t1688, i32 0
  store ptr %t1660, ptr %t1689
  %t1690 = getelementptr ptr, ptr %t1688, i32 1
  store ptr %t1661, ptr %t1690
  %t1691 = getelementptr ptr, ptr %t1688, i32 2
  store ptr %t1662, ptr %t1691
  %t1692 = getelementptr ptr, ptr %t1688, i32 3
  store ptr %t1663, ptr %t1692
  %t1693 = getelementptr ptr, ptr %t1688, i32 4
  store ptr %t1664, ptr %t1693
  %t1694 = getelementptr ptr, ptr %t1688, i32 5
  store ptr %t1665, ptr %t1694
  %t1695 = getelementptr ptr, ptr %t1688, i32 6
  store ptr %t1666, ptr %t1695
  %t1696 = getelementptr ptr, ptr %t1688, i32 7
  store ptr %t1667, ptr %t1696
  %t1697 = getelementptr ptr, ptr %t1688, i32 8
  store ptr %t1668, ptr %t1697
  %t1698 = getelementptr ptr, ptr %t1688, i32 9
  store ptr %t1669, ptr %t1698
  %t1699 = getelementptr ptr, ptr %t1688, i32 10
  store ptr %t1670, ptr %t1699
  %t1700 = getelementptr ptr, ptr %t1688, i32 11
  store ptr %t1671, ptr %t1700
  %t1701 = getelementptr ptr, ptr %t1688, i32 12
  store ptr %t1672, ptr %t1701
  %t1702 = getelementptr ptr, ptr %t1688, i32 13
  store ptr %t1673, ptr %t1702
  %t1703 = getelementptr ptr, ptr %t1688, i32 14
  store ptr %t1674, ptr %t1703
  %t1704 = getelementptr ptr, ptr %t1688, i32 15
  store ptr %t1675, ptr %t1704
  %t1705 = getelementptr ptr, ptr %t1688, i32 16
  store ptr %t1676, ptr %t1705
  %t1706 = getelementptr ptr, ptr %t1688, i32 17
  store ptr %t1677, ptr %t1706
  %t1707 = getelementptr ptr, ptr %t1688, i32 18
  store ptr %t1678, ptr %t1707
  %t1708 = getelementptr ptr, ptr %t1688, i32 19
  store ptr %t1679, ptr %t1708
  %t1709 = getelementptr ptr, ptr %t1688, i32 20
  store ptr %t1680, ptr %t1709
  %t1710 = getelementptr ptr, ptr %t1688, i32 21
  store ptr %t1681, ptr %t1710
  %t1711 = getelementptr ptr, ptr %t1688, i32 22
  store ptr %t1682, ptr %t1711
  %t1712 = getelementptr ptr, ptr %t1688, i32 23
  store ptr %t1683, ptr %t1712
  %t1713 = getelementptr ptr, ptr %t1688, i32 24
  store ptr %t1684, ptr %t1713
  %t1714 = getelementptr ptr, ptr %t1688, i32 25
  store ptr %t1685, ptr %t1714
  %t1715 = getelementptr ptr, ptr %t1688, i32 26
  store ptr %t1686, ptr %t1715
  %t1716 = getelementptr [28 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1658, ptr %t1687, ptr %t1688, ptr %t1716, i32 27, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb64
bb64:
  br label %do_prelude56
do_prelude56:
  store i32 1, ptr %t23
  %t1717 = icmp sle i32 1, 8
  %t1718 = icmp ne i32 1, 0
  br i1 %t1718, label %do_trip_range59, label %do_trip_zero_step60
do_trip_zero_step60:
  %t1719 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1719, i32 201, i32 7)
  %t1720 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1720)
  call void @llvm.trap()
  unreachable
do_trip_range59:
  br i1 %t1717, label %do_trip_calc57, label %do_trip_empty58
do_trip_calc57:
  %t1721 = sub i32 8, 1
  %t1722 = add i32 %t1721, 1
  %t1723 = sdiv i32 %t1722, 1
  %t1724 = sext i32 %t1723 to i64
  br label %do_trip_done61
do_trip_empty58:
  br label %do_trip_done61
do_trip_done61:
  %t1725 = phi i64 [ %t1724, %do_trip_calc57 ], [ 0, %do_trip_empty58 ]
  br label %do_test62
do_test62:
  %t1726 = phi i64 [ 0, %do_trip_done61 ], [ %t1727, %do_inc63 ]
  %t1728 = icmp slt i64 %t1726, %t1725
  br i1 %t1728, label %bb65, label %bb86
bb65:
  store i32 0, ptr %t24
  %t1729 = sext i32 4 to i64
  %t1730 = sub i64 %t1729, 1
  %t1731 = mul i64 %t1730, 1
  %t1732 = add i64 0, %t1731
  %t1733 = getelementptr i32, ptr %t2, i64 %t1732
  %t1734 = load i32, ptr %t1733
  %t1735 = load i32, ptr %t18
  %t1736 = icmp eq i32 %t1734, %t1735
  br i1 %t1736, label %if_then64, label %bb67
if_then64:
  %t1737 = load i32, ptr %t24
  %t1738 = add i32 %t1737, 1
  store i32 %t1738, ptr %t24
  br label %bb67
bb67:
  %t1739 = sext i32 8 to i64
  %t1740 = sub i64 %t1739, 1
  %t1741 = mul i64 %t1740, 1
  %t1742 = add i64 0, %t1741
  %t1743 = getelementptr i32, ptr %t2, i64 %t1742
  %t1744 = load i32, ptr %t1743
  %t1745 = load i32, ptr %t18
  %t1746 = sext i32 %t1745 to i64
  %t1747 = sub i64 %t1746, 1
  %t1748 = mul i64 %t1747, 1
  %t1749 = add i64 0, %t1748
  %t1750 = sext i32 1 to i64
  %t1751 = sub i64 %t1750, 1
  %t1752 = sext i32 31 to i64
  %t1753 = mul i64 1, %t1752
  %t1754 = mul i64 %t1751, %t1753
  %t1755 = add i64 %t1749, %t1754
  %t1756 = getelementptr i32, ptr %t0, i64 %t1755
  %t1757 = load i32, ptr %t1756
  %t1758 = icmp eq i32 %t1744, %t1757
  br i1 %t1758, label %if_then65, label %bb68
if_then65:
  %t1759 = load i32, ptr %t24
  %t1760 = add i32 %t1759, 1
  store i32 %t1760, ptr %t24
  br label %bb68
bb68:
  %t1761 = sext i32 12 to i64
  %t1762 = sub i64 %t1761, 1
  %t1763 = mul i64 %t1762, 1
  %t1764 = add i64 0, %t1763
  %t1765 = getelementptr i32, ptr %t2, i64 %t1764
  %t1766 = load i32, ptr %t1765
  %t1767 = load i32, ptr %t18
  %t1768 = sext i32 %t1767 to i64
  %t1769 = sub i64 %t1768, 1
  %t1770 = mul i64 %t1769, 1
  %t1771 = add i64 0, %t1770
  %t1772 = sext i32 5 to i64
  %t1773 = sub i64 %t1772, 1
  %t1774 = sext i32 31 to i64
  %t1775 = mul i64 1, %t1774
  %t1776 = mul i64 %t1773, %t1775
  %t1777 = add i64 %t1771, %t1776
  %t1778 = getelementptr i32, ptr %t0, i64 %t1777
  %t1779 = load i32, ptr %t1778
  %t1780 = icmp eq i32 %t1766, %t1779
  br i1 %t1780, label %if_then66, label %bb69
if_then66:
  %t1781 = load i32, ptr %t24
  %t1782 = add i32 %t1781, 1
  store i32 %t1782, ptr %t24
  br label %bb69
bb69:
  %t1783 = sext i32 16 to i64
  %t1784 = sub i64 %t1783, 1
  %t1785 = mul i64 %t1784, 1
  %t1786 = add i64 0, %t1785
  %t1787 = getelementptr i32, ptr %t2, i64 %t1786
  %t1788 = load i32, ptr %t1787
  %t1789 = load i32, ptr %t18
  %t1790 = sext i32 %t1789 to i64
  %t1791 = sub i64 %t1790, 1
  %t1792 = mul i64 %t1791, 1
  %t1793 = add i64 0, %t1792
  %t1794 = sext i32 9 to i64
  %t1795 = sub i64 %t1794, 1
  %t1796 = sext i32 31 to i64
  %t1797 = mul i64 1, %t1796
  %t1798 = mul i64 %t1795, %t1797
  %t1799 = add i64 %t1793, %t1798
  %t1800 = getelementptr i32, ptr %t0, i64 %t1799
  %t1801 = load i32, ptr %t1800
  %t1802 = icmp eq i32 %t1788, %t1801
  br i1 %t1802, label %if_then67, label %bb70
if_then67:
  %t1803 = load i32, ptr %t24
  %t1804 = add i32 %t1803, 1
  store i32 %t1804, ptr %t24
  br label %bb70
bb70:
  %t1805 = sext i32 20 to i64
  %t1806 = sub i64 %t1805, 1
  %t1807 = mul i64 %t1806, 1
  %t1808 = add i64 0, %t1807
  %t1809 = getelementptr i32, ptr %t2, i64 %t1808
  %t1810 = load i32, ptr %t1809
  %t1811 = load i32, ptr %t18
  %t1812 = sext i32 %t1811 to i64
  %t1813 = sub i64 %t1812, 1
  %t1814 = mul i64 %t1813, 1
  %t1815 = add i64 0, %t1814
  %t1816 = sext i32 13 to i64
  %t1817 = sub i64 %t1816, 1
  %t1818 = sext i32 31 to i64
  %t1819 = mul i64 1, %t1818
  %t1820 = mul i64 %t1817, %t1819
  %t1821 = add i64 %t1815, %t1820
  %t1822 = getelementptr i32, ptr %t0, i64 %t1821
  %t1823 = load i32, ptr %t1822
  %t1824 = icmp eq i32 %t1810, %t1823
  br i1 %t1824, label %if_then68, label %bb71
if_then68:
  %t1825 = load i32, ptr %t24
  %t1826 = add i32 %t1825, 1
  store i32 %t1826, ptr %t24
  br label %bb71
bb71:
  %t1827 = sext i32 27 to i64
  %t1828 = sub i64 %t1827, 1
  %t1829 = mul i64 %t1828, 1
  %t1830 = add i64 0, %t1829
  %t1831 = getelementptr i32, ptr %t2, i64 %t1830
  %t1832 = load i32, ptr %t1831
  %t1833 = load i32, ptr %t18
  %t1834 = sext i32 %t1833 to i64
  %t1835 = sub i64 %t1834, 1
  %t1836 = mul i64 %t1835, 1
  %t1837 = add i64 0, %t1836
  %t1838 = sext i32 20 to i64
  %t1839 = sub i64 %t1838, 1
  %t1840 = sext i32 31 to i64
  %t1841 = mul i64 1, %t1840
  %t1842 = mul i64 %t1839, %t1841
  %t1843 = add i64 %t1837, %t1842
  %t1844 = getelementptr i32, ptr %t0, i64 %t1843
  %t1845 = load i32, ptr %t1844
  %t1846 = icmp eq i32 %t1832, %t1845
  br i1 %t1846, label %if_then69, label %L41200
if_then69:
  %t1847 = load i32, ptr %t24
  %t1848 = add i32 %t1847, 1
  store i32 %t1848, ptr %t24
  br label %L41200
L41200:
  %t1849 = load i32, ptr %t24
  %t1850 = sub i32 %t1849, 6
  %t1851 = icmp slt i32 %t1850, 0
  br i1 %t1851, label %L21200, label %arith_if_zero70
arith_if_zero70:
  %t1852 = icmp eq i32 %t1850, 0
  br i1 %t1852, label %L11200, label %L21200
L11200:
  %t1853 = load i32, ptr %t7
  %t1854 = add i32 %t1853, 1
  store i32 %t1854, ptr %t7
  br label %bb74
bb74:
  %t1855 = load i32, ptr %t6
  %t1856 = load i32, ptr %t22
  %t1857 = getelementptr [21 x i8], ptr @str16, i32 0, i32 0
  %t1858 = alloca i32, i32 1
  %t1859 = getelementptr i32, ptr %t1858, i32 0
  store i32 %t1856, ptr %t1859
  %t1860 = alloca ptr, i32 1
  %t1861 = getelementptr ptr, ptr %t1860, i32 0
  store ptr %t1859, ptr %t1861
  %t1862 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1855, ptr %t1857, ptr %t1860, ptr %t1862, i32 1, i32 0)
  br label %bb75
bb75:
  br label %L1210
L21200:
  %t1863 = load i32, ptr %t8
  %t1864 = add i32 %t1863, 1
  store i32 %t1864, ptr %t8
  br label %bb77
bb77:
  %t1865 = load i32, ptr %t24
  store i32 %t1865, ptr %t25
  store i32 6, ptr %t26
  %t1866 = load i32, ptr %t6
  %t1867 = load i32, ptr %t22
  %t1868 = load i32, ptr %t25
  %t1869 = load i32, ptr %t26
  %t1870 = getelementptr [46 x i8], ptr @str18, i32 0, i32 0
  %t1871 = alloca i32, i32 3
  %t1872 = getelementptr i32, ptr %t1871, i32 0
  store i32 %t1867, ptr %t1872
  %t1873 = getelementptr i32, ptr %t1871, i32 1
  store i32 %t1868, ptr %t1873
  %t1874 = getelementptr i32, ptr %t1871, i32 2
  store i32 %t1869, ptr %t1874
  %t1875 = alloca ptr, i32 3
  %t1876 = getelementptr ptr, ptr %t1875, i32 0
  store ptr %t1872, ptr %t1876
  %t1877 = getelementptr ptr, ptr %t1875, i32 1
  store ptr %t1873, ptr %t1877
  %t1878 = getelementptr ptr, ptr %t1875, i32 2
  store ptr %t1874, ptr %t1878
  %t1879 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1866, ptr %t1870, ptr %t1875, ptr %t1879, i32 3, i32 0)
  br label %L1210
L1210:
  br label %bb81
bb81:
  %t1880 = load i32, ptr %t22
  %t1881 = add i32 %t1880, 1
  store i32 %t1881, ptr %t22
  %t1882 = load i32, ptr %t23
  %t1883 = icmp eq i32 %t1882, 8
  br i1 %t1883, label %if_then71, label %bb83
if_then71:
  br label %L1221
bb83:
  %t1884 = load i32, ptr %t11
  %t1885 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1885, i32 236, i32 7)
  %t1886 = getelementptr i32, ptr %t2, i32 0
  %t1887 = getelementptr i32, ptr %t2, i32 1
  %t1888 = getelementptr i32, ptr %t2, i32 2
  %t1889 = getelementptr i32, ptr %t2, i32 3
  %t1890 = getelementptr i32, ptr %t2, i32 4
  %t1891 = getelementptr i32, ptr %t2, i32 5
  %t1892 = getelementptr i32, ptr %t2, i32 6
  %t1893 = getelementptr i32, ptr %t2, i32 7
  %t1894 = getelementptr i32, ptr %t2, i32 8
  %t1895 = getelementptr i32, ptr %t2, i32 9
  %t1896 = getelementptr i32, ptr %t2, i32 10
  %t1897 = getelementptr i32, ptr %t2, i32 11
  %t1898 = getelementptr i32, ptr %t2, i32 12
  %t1899 = getelementptr i32, ptr %t2, i32 13
  %t1900 = getelementptr i32, ptr %t2, i32 14
  %t1901 = getelementptr i32, ptr %t2, i32 15
  %t1902 = getelementptr i32, ptr %t2, i32 16
  %t1903 = getelementptr i32, ptr %t2, i32 17
  %t1904 = getelementptr i32, ptr %t2, i32 18
  %t1905 = getelementptr i32, ptr %t2, i32 19
  %t1906 = getelementptr i32, ptr %t2, i32 20
  %t1907 = getelementptr i32, ptr %t2, i32 21
  %t1908 = getelementptr i32, ptr %t2, i32 22
  %t1909 = getelementptr i32, ptr %t2, i32 23
  %t1910 = getelementptr i32, ptr %t2, i32 24
  %t1911 = getelementptr i32, ptr %t2, i32 25
  %t1912 = getelementptr i32, ptr %t2, i32 26
  %t1913 = getelementptr [99 x i8], ptr @str20, i32 0, i32 0
  %t1914 = alloca ptr, i32 27
  %t1915 = getelementptr ptr, ptr %t1914, i32 0
  store ptr %t1886, ptr %t1915
  %t1916 = getelementptr ptr, ptr %t1914, i32 1
  store ptr %t1887, ptr %t1916
  %t1917 = getelementptr ptr, ptr %t1914, i32 2
  store ptr %t1888, ptr %t1917
  %t1918 = getelementptr ptr, ptr %t1914, i32 3
  store ptr %t1889, ptr %t1918
  %t1919 = getelementptr ptr, ptr %t1914, i32 4
  store ptr %t1890, ptr %t1919
  %t1920 = getelementptr ptr, ptr %t1914, i32 5
  store ptr %t1891, ptr %t1920
  %t1921 = getelementptr ptr, ptr %t1914, i32 6
  store ptr %t1892, ptr %t1921
  %t1922 = getelementptr ptr, ptr %t1914, i32 7
  store ptr %t1893, ptr %t1922
  %t1923 = getelementptr ptr, ptr %t1914, i32 8
  store ptr %t1894, ptr %t1923
  %t1924 = getelementptr ptr, ptr %t1914, i32 9
  store ptr %t1895, ptr %t1924
  %t1925 = getelementptr ptr, ptr %t1914, i32 10
  store ptr %t1896, ptr %t1925
  %t1926 = getelementptr ptr, ptr %t1914, i32 11
  store ptr %t1897, ptr %t1926
  %t1927 = getelementptr ptr, ptr %t1914, i32 12
  store ptr %t1898, ptr %t1927
  %t1928 = getelementptr ptr, ptr %t1914, i32 13
  store ptr %t1899, ptr %t1928
  %t1929 = getelementptr ptr, ptr %t1914, i32 14
  store ptr %t1900, ptr %t1929
  %t1930 = getelementptr ptr, ptr %t1914, i32 15
  store ptr %t1901, ptr %t1930
  %t1931 = getelementptr ptr, ptr %t1914, i32 16
  store ptr %t1902, ptr %t1931
  %t1932 = getelementptr ptr, ptr %t1914, i32 17
  store ptr %t1903, ptr %t1932
  %t1933 = getelementptr ptr, ptr %t1914, i32 18
  store ptr %t1904, ptr %t1933
  %t1934 = getelementptr ptr, ptr %t1914, i32 19
  store ptr %t1905, ptr %t1934
  %t1935 = getelementptr ptr, ptr %t1914, i32 20
  store ptr %t1906, ptr %t1935
  %t1936 = getelementptr ptr, ptr %t1914, i32 21
  store ptr %t1907, ptr %t1936
  %t1937 = getelementptr ptr, ptr %t1914, i32 22
  store ptr %t1908, ptr %t1937
  %t1938 = getelementptr ptr, ptr %t1914, i32 23
  store ptr %t1909, ptr %t1938
  %t1939 = getelementptr ptr, ptr %t1914, i32 24
  store ptr %t1910, ptr %t1939
  %t1940 = getelementptr ptr, ptr %t1914, i32 25
  store ptr %t1911, ptr %t1940
  %t1941 = getelementptr ptr, ptr %t1914, i32 26
  store ptr %t1912, ptr %t1941
  %t1942 = getelementptr [28 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1884, ptr %t1913, ptr %t1914, ptr %t1942, i32 27, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb84
bb84:
  %t1943 = load i32, ptr %t18
  %t1944 = add i32 %t1943, 4
  store i32 %t1944, ptr %t18
  br label %L1212
L1212:
  br label %do_inc63
do_inc63:
  %t1945 = load i32, ptr %t23
  %t1946 = add i32 %t1945, 1
  store i32 %t1946, ptr %t23
  %t1727 = add i64 %t1726, 1
  br label %do_test62
bb86:
  %t1947 = load i32, ptr %t10
  %t1948 = icmp slt i32 %t1947, 0
  br i1 %t1948, label %L31200, label %arith_if_zero72
arith_if_zero72:
  %t1949 = icmp eq i32 %t1947, 0
  br i1 %t1949, label %L1221, label %L31200
L31200:
  %t1950 = load i32, ptr %t9
  %t1951 = add i32 %t1950, 1
  store i32 %t1951, ptr %t9
  br label %bb88
bb88:
  %t1952 = load i32, ptr %t6
  %t1953 = load i32, ptr %t22
  %t1954 = getelementptr [24 x i8], ptr @str21, i32 0, i32 0
  %t1955 = alloca i32, i32 1
  %t1956 = getelementptr i32, ptr %t1955, i32 0
  store i32 %t1953, ptr %t1956
  %t1957 = alloca ptr, i32 1
  %t1958 = getelementptr ptr, ptr %t1957, i32 0
  store ptr %t1956, ptr %t1958
  %t1959 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1952, ptr %t1954, ptr %t1957, ptr %t1959, i32 1, i32 0)
  br label %L1221
L1221:
  br label %bb90
bb90:
  store i32 122, ptr %t22
  %t1960 = load i32, ptr %t10
  %t1961 = icmp slt i32 %t1960, 0
  br i1 %t1961, label %L31220, label %arith_if_zero73
arith_if_zero73:
  %t1962 = icmp eq i32 %t1960, 0
  br i1 %t1962, label %L1220, label %L31220
L1220:
  br label %bb93
bb93:
  %t1963 = load i32, ptr %t11
  %t1964 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1964, i32 254, i32 7)
  %t1965 = getelementptr i32, ptr %t2, i32 0
  %t1966 = getelementptr i32, ptr %t2, i32 1
  %t1967 = getelementptr i32, ptr %t2, i32 2
  %t1968 = getelementptr i32, ptr %t2, i32 3
  %t1969 = getelementptr i32, ptr %t2, i32 4
  %t1970 = getelementptr i32, ptr %t2, i32 5
  %t1971 = getelementptr i32, ptr %t2, i32 6
  %t1972 = getelementptr i32, ptr %t2, i32 7
  %t1973 = getelementptr i32, ptr %t2, i32 8
  %t1974 = getelementptr i32, ptr %t2, i32 9
  %t1975 = getelementptr i32, ptr %t2, i32 10
  %t1976 = getelementptr i32, ptr %t2, i32 11
  %t1977 = getelementptr i32, ptr %t2, i32 12
  %t1978 = getelementptr i32, ptr %t2, i32 13
  %t1979 = getelementptr i32, ptr %t2, i32 14
  %t1980 = getelementptr i32, ptr %t2, i32 15
  %t1981 = getelementptr i32, ptr %t2, i32 16
  %t1982 = getelementptr i32, ptr %t2, i32 17
  %t1983 = getelementptr i32, ptr %t2, i32 18
  %t1984 = getelementptr i32, ptr %t2, i32 19
  %t1985 = getelementptr i32, ptr %t2, i32 20
  %t1986 = getelementptr i32, ptr %t2, i32 21
  %t1987 = getelementptr i32, ptr %t2, i32 22
  %t1988 = getelementptr i32, ptr %t2, i32 23
  %t1989 = getelementptr i32, ptr %t2, i32 24
  %t1990 = getelementptr i32, ptr %t2, i32 25
  %t1991 = getelementptr i32, ptr %t2, i32 26
  %t1992 = getelementptr [88 x i8], ptr @str22, i32 0, i32 0
  %t1993 = alloca ptr, i32 27
  %t1994 = getelementptr ptr, ptr %t1993, i32 0
  store ptr %t1965, ptr %t1994
  %t1995 = getelementptr ptr, ptr %t1993, i32 1
  store ptr %t1966, ptr %t1995
  %t1996 = getelementptr ptr, ptr %t1993, i32 2
  store ptr %t1967, ptr %t1996
  %t1997 = getelementptr ptr, ptr %t1993, i32 3
  store ptr %t1968, ptr %t1997
  %t1998 = getelementptr ptr, ptr %t1993, i32 4
  store ptr %t1969, ptr %t1998
  %t1999 = getelementptr ptr, ptr %t1993, i32 5
  store ptr %t1970, ptr %t1999
  %t2000 = getelementptr ptr, ptr %t1993, i32 6
  store ptr %t1971, ptr %t2000
  %t2001 = getelementptr ptr, ptr %t1993, i32 7
  store ptr %t1972, ptr %t2001
  %t2002 = getelementptr ptr, ptr %t1993, i32 8
  store ptr %t1973, ptr %t2002
  %t2003 = getelementptr ptr, ptr %t1993, i32 9
  store ptr %t1974, ptr %t2003
  %t2004 = getelementptr ptr, ptr %t1993, i32 10
  store ptr %t1975, ptr %t2004
  %t2005 = getelementptr ptr, ptr %t1993, i32 11
  store ptr %t1976, ptr %t2005
  %t2006 = getelementptr ptr, ptr %t1993, i32 12
  store ptr %t1977, ptr %t2006
  %t2007 = getelementptr ptr, ptr %t1993, i32 13
  store ptr %t1978, ptr %t2007
  %t2008 = getelementptr ptr, ptr %t1993, i32 14
  store ptr %t1979, ptr %t2008
  %t2009 = getelementptr ptr, ptr %t1993, i32 15
  store ptr %t1980, ptr %t2009
  %t2010 = getelementptr ptr, ptr %t1993, i32 16
  store ptr %t1981, ptr %t2010
  %t2011 = getelementptr ptr, ptr %t1993, i32 17
  store ptr %t1982, ptr %t2011
  %t2012 = getelementptr ptr, ptr %t1993, i32 18
  store ptr %t1983, ptr %t2012
  %t2013 = getelementptr ptr, ptr %t1993, i32 19
  store ptr %t1984, ptr %t2013
  %t2014 = getelementptr ptr, ptr %t1993, i32 20
  store ptr %t1985, ptr %t2014
  %t2015 = getelementptr ptr, ptr %t1993, i32 21
  store ptr %t1986, ptr %t2015
  %t2016 = getelementptr ptr, ptr %t1993, i32 22
  store ptr %t1987, ptr %t2016
  %t2017 = getelementptr ptr, ptr %t1993, i32 23
  store ptr %t1988, ptr %t2017
  %t2018 = getelementptr ptr, ptr %t1993, i32 24
  store ptr %t1989, ptr %t2018
  %t2019 = getelementptr ptr, ptr %t1993, i32 25
  store ptr %t1990, ptr %t2019
  %t2020 = getelementptr ptr, ptr %t1993, i32 26
  store ptr %t1991, ptr %t2020
  %t2021 = getelementptr [28 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1963, ptr %t1992, ptr %t1993, ptr %t2021, i32 27, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb94
bb94:
  %t2022 = sext i32 27 to i64
  %t2023 = sub i64 %t2022, 1
  %t2024 = mul i64 %t2023, 1
  %t2025 = add i64 0, %t2024
  %t2026 = getelementptr i32, ptr %t2, i64 %t2025
  %t2027 = load i32, ptr %t2026
  store i32 %t2027, ptr %t25
  br label %L41220
L31220:
  %t2028 = load i32, ptr %t9
  %t2029 = add i32 %t2028, 1
  store i32 %t2029, ptr %t9
  br label %bb97
bb97:
  %t2030 = load i32, ptr %t6
  %t2031 = load i32, ptr %t22
  %t2032 = getelementptr [24 x i8], ptr @str21, i32 0, i32 0
  %t2033 = alloca i32, i32 1
  %t2034 = getelementptr i32, ptr %t2033, i32 0
  store i32 %t2031, ptr %t2034
  %t2035 = alloca ptr, i32 1
  %t2036 = getelementptr ptr, ptr %t2035, i32 0
  store ptr %t2034, ptr %t2036
  %t2037 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2030, ptr %t2032, ptr %t2035, ptr %t2037, i32 1, i32 0)
  br label %bb98
bb98:
  %t2038 = load i32, ptr %t10
  %t2039 = icmp slt i32 %t2038, 0
  br i1 %t2039, label %L41220, label %arith_if_zero74
arith_if_zero74:
  %t2040 = icmp eq i32 %t2038, 0
  br i1 %t2040, label %L1231, label %L41220
L41220:
  %t2041 = load i32, ptr %t25
  %t2042 = sub i32 %t2041, 340
  %t2043 = icmp slt i32 %t2042, 0
  br i1 %t2043, label %L21220, label %arith_if_zero75
arith_if_zero75:
  %t2044 = icmp eq i32 %t2042, 0
  br i1 %t2044, label %L11220, label %L21220
L11220:
  %t2045 = load i32, ptr %t7
  %t2046 = add i32 %t2045, 1
  store i32 %t2046, ptr %t7
  br label %bb101
bb101:
  %t2047 = load i32, ptr %t6
  %t2048 = load i32, ptr %t22
  %t2049 = getelementptr [21 x i8], ptr @str16, i32 0, i32 0
  %t2050 = alloca i32, i32 1
  %t2051 = getelementptr i32, ptr %t2050, i32 0
  store i32 %t2048, ptr %t2051
  %t2052 = alloca ptr, i32 1
  %t2053 = getelementptr ptr, ptr %t2052, i32 0
  store ptr %t2051, ptr %t2053
  %t2054 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2047, ptr %t2049, ptr %t2052, ptr %t2054, i32 1, i32 0)
  br label %bb102
bb102:
  br label %L1231
L21220:
  %t2055 = load i32, ptr %t8
  %t2056 = add i32 %t2055, 1
  store i32 %t2056, ptr %t8
  br label %bb104
bb104:
  store i32 340, ptr %t26
  %t2057 = load i32, ptr %t6
  %t2058 = load i32, ptr %t22
  %t2059 = load i32, ptr %t25
  %t2060 = load i32, ptr %t26
  %t2061 = getelementptr [46 x i8], ptr @str18, i32 0, i32 0
  %t2062 = alloca i32, i32 3
  %t2063 = getelementptr i32, ptr %t2062, i32 0
  store i32 %t2058, ptr %t2063
  %t2064 = getelementptr i32, ptr %t2062, i32 1
  store i32 %t2059, ptr %t2064
  %t2065 = getelementptr i32, ptr %t2062, i32 2
  store i32 %t2060, ptr %t2065
  %t2066 = alloca ptr, i32 3
  %t2067 = getelementptr ptr, ptr %t2066, i32 0
  store ptr %t2063, ptr %t2067
  %t2068 = getelementptr ptr, ptr %t2066, i32 1
  store ptr %t2064, ptr %t2068
  %t2069 = getelementptr ptr, ptr %t2066, i32 2
  store ptr %t2065, ptr %t2069
  %t2070 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2057, ptr %t2061, ptr %t2066, ptr %t2070, i32 3, i32 0)
  br label %L1231
L1231:
  br label %bb107
bb107:
  store i32 123, ptr %t22
  %t2071 = load i32, ptr %t10
  %t2072 = icmp slt i32 %t2071, 0
  br i1 %t2072, label %L31230, label %arith_if_zero76
arith_if_zero76:
  %t2073 = icmp eq i32 %t2071, 0
  br i1 %t2073, label %L1230, label %L31230
L1230:
  br label %bb110
bb110:
  %t2074 = load i32, ptr %t11
  %t2075 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2075, i32 277, i32 7)
  %t2076 = getelementptr i32, ptr %t2, i32 0
  %t2077 = getelementptr i32, ptr %t2, i32 1
  %t2078 = getelementptr i32, ptr %t2, i32 2
  %t2079 = getelementptr i32, ptr %t2, i32 3
  %t2080 = getelementptr i32, ptr %t2, i32 4
  %t2081 = getelementptr i32, ptr %t2, i32 5
  %t2082 = getelementptr i32, ptr %t2, i32 6
  %t2083 = getelementptr i32, ptr %t2, i32 7
  %t2084 = getelementptr i32, ptr %t2, i32 8
  %t2085 = getelementptr i32, ptr %t2, i32 9
  %t2086 = getelementptr i32, ptr %t2, i32 10
  %t2087 = getelementptr i32, ptr %t2, i32 11
  %t2088 = getelementptr i32, ptr %t2, i32 12
  %t2089 = getelementptr i32, ptr %t2, i32 13
  %t2090 = getelementptr i32, ptr %t2, i32 14
  %t2091 = getelementptr i32, ptr %t2, i32 15
  %t2092 = getelementptr i32, ptr %t2, i32 16
  %t2093 = getelementptr i32, ptr %t2, i32 17
  %t2094 = getelementptr i32, ptr %t2, i32 18
  %t2095 = getelementptr i32, ptr %t2, i32 19
  %t2096 = getelementptr i32, ptr %t2, i32 20
  %t2097 = getelementptr i32, ptr %t2, i32 21
  %t2098 = getelementptr i32, ptr %t2, i32 22
  %t2099 = getelementptr i32, ptr %t2, i32 23
  %t2100 = getelementptr i32, ptr %t2, i32 24
  %t2101 = getelementptr i32, ptr %t2, i32 25
  %t2102 = getelementptr i32, ptr %t2, i32 26
  %t2103 = getelementptr [83 x i8], ptr @str14, i32 0, i32 0
  %t2104 = alloca ptr, i32 27
  %t2105 = getelementptr ptr, ptr %t2104, i32 0
  store ptr %t2076, ptr %t2105
  %t2106 = getelementptr ptr, ptr %t2104, i32 1
  store ptr %t2077, ptr %t2106
  %t2107 = getelementptr ptr, ptr %t2104, i32 2
  store ptr %t2078, ptr %t2107
  %t2108 = getelementptr ptr, ptr %t2104, i32 3
  store ptr %t2079, ptr %t2108
  %t2109 = getelementptr ptr, ptr %t2104, i32 4
  store ptr %t2080, ptr %t2109
  %t2110 = getelementptr ptr, ptr %t2104, i32 5
  store ptr %t2081, ptr %t2110
  %t2111 = getelementptr ptr, ptr %t2104, i32 6
  store ptr %t2082, ptr %t2111
  %t2112 = getelementptr ptr, ptr %t2104, i32 7
  store ptr %t2083, ptr %t2112
  %t2113 = getelementptr ptr, ptr %t2104, i32 8
  store ptr %t2084, ptr %t2113
  %t2114 = getelementptr ptr, ptr %t2104, i32 9
  store ptr %t2085, ptr %t2114
  %t2115 = getelementptr ptr, ptr %t2104, i32 10
  store ptr %t2086, ptr %t2115
  %t2116 = getelementptr ptr, ptr %t2104, i32 11
  store ptr %t2087, ptr %t2116
  %t2117 = getelementptr ptr, ptr %t2104, i32 12
  store ptr %t2088, ptr %t2117
  %t2118 = getelementptr ptr, ptr %t2104, i32 13
  store ptr %t2089, ptr %t2118
  %t2119 = getelementptr ptr, ptr %t2104, i32 14
  store ptr %t2090, ptr %t2119
  %t2120 = getelementptr ptr, ptr %t2104, i32 15
  store ptr %t2091, ptr %t2120
  %t2121 = getelementptr ptr, ptr %t2104, i32 16
  store ptr %t2092, ptr %t2121
  %t2122 = getelementptr ptr, ptr %t2104, i32 17
  store ptr %t2093, ptr %t2122
  %t2123 = getelementptr ptr, ptr %t2104, i32 18
  store ptr %t2094, ptr %t2123
  %t2124 = getelementptr ptr, ptr %t2104, i32 19
  store ptr %t2095, ptr %t2124
  %t2125 = getelementptr ptr, ptr %t2104, i32 20
  store ptr %t2096, ptr %t2125
  %t2126 = getelementptr ptr, ptr %t2104, i32 21
  store ptr %t2097, ptr %t2126
  %t2127 = getelementptr ptr, ptr %t2104, i32 22
  store ptr %t2098, ptr %t2127
  %t2128 = getelementptr ptr, ptr %t2104, i32 23
  store ptr %t2099, ptr %t2128
  %t2129 = getelementptr ptr, ptr %t2104, i32 24
  store ptr %t2100, ptr %t2129
  %t2130 = getelementptr ptr, ptr %t2104, i32 25
  store ptr %t2101, ptr %t2130
  %t2131 = getelementptr ptr, ptr %t2104, i32 26
  store ptr %t2102, ptr %t2131
  %t2132 = getelementptr [28 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t2074, ptr %t2103, ptr %t2104, ptr %t2132, i32 27, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb111
bb111:
  %t2133 = sext i32 27 to i64
  %t2134 = sub i64 %t2133, 1
  %t2135 = mul i64 %t2134, 1
  %t2136 = add i64 0, %t2135
  %t2137 = getelementptr i32, ptr %t2, i64 %t2136
  %t2138 = load i32, ptr %t2137
  store i32 %t2138, ptr %t25
  br label %L41230
L31230:
  %t2139 = load i32, ptr %t9
  %t2140 = add i32 %t2139, 1
  store i32 %t2140, ptr %t9
  br label %bb114
bb114:
  %t2141 = load i32, ptr %t6
  %t2142 = load i32, ptr %t22
  %t2143 = getelementptr [24 x i8], ptr @str21, i32 0, i32 0
  %t2144 = alloca i32, i32 1
  %t2145 = getelementptr i32, ptr %t2144, i32 0
  store i32 %t2142, ptr %t2145
  %t2146 = alloca ptr, i32 1
  %t2147 = getelementptr ptr, ptr %t2146, i32 0
  store ptr %t2145, ptr %t2147
  %t2148 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2141, ptr %t2143, ptr %t2146, ptr %t2148, i32 1, i32 0)
  br label %bb115
bb115:
  %t2149 = load i32, ptr %t10
  %t2150 = icmp slt i32 %t2149, 0
  br i1 %t2150, label %L41230, label %arith_if_zero77
arith_if_zero77:
  %t2151 = icmp eq i32 %t2149, 0
  br i1 %t2151, label %L1241, label %L41230
L41230:
  %t2152 = load i32, ptr %t25
  %t2153 = sub i32 %t2152, 150
  %t2154 = icmp slt i32 %t2153, 0
  br i1 %t2154, label %L21230, label %arith_if_zero78
arith_if_zero78:
  %t2155 = icmp eq i32 %t2153, 0
  br i1 %t2155, label %L11230, label %L21230
L11230:
  %t2156 = load i32, ptr %t7
  %t2157 = add i32 %t2156, 1
  store i32 %t2157, ptr %t7
  br label %bb118
bb118:
  %t2158 = load i32, ptr %t6
  %t2159 = load i32, ptr %t22
  %t2160 = getelementptr [21 x i8], ptr @str16, i32 0, i32 0
  %t2161 = alloca i32, i32 1
  %t2162 = getelementptr i32, ptr %t2161, i32 0
  store i32 %t2159, ptr %t2162
  %t2163 = alloca ptr, i32 1
  %t2164 = getelementptr ptr, ptr %t2163, i32 0
  store ptr %t2162, ptr %t2164
  %t2165 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2158, ptr %t2160, ptr %t2163, ptr %t2165, i32 1, i32 0)
  br label %bb119
bb119:
  br label %L1241
L21230:
  %t2166 = load i32, ptr %t8
  %t2167 = add i32 %t2166, 1
  store i32 %t2167, ptr %t8
  br label %bb121
bb121:
  store i32 150, ptr %t26
  %t2168 = load i32, ptr %t6
  %t2169 = load i32, ptr %t22
  %t2170 = load i32, ptr %t25
  %t2171 = load i32, ptr %t26
  %t2172 = getelementptr [46 x i8], ptr @str18, i32 0, i32 0
  %t2173 = alloca i32, i32 3
  %t2174 = getelementptr i32, ptr %t2173, i32 0
  store i32 %t2169, ptr %t2174
  %t2175 = getelementptr i32, ptr %t2173, i32 1
  store i32 %t2170, ptr %t2175
  %t2176 = getelementptr i32, ptr %t2173, i32 2
  store i32 %t2171, ptr %t2176
  %t2177 = alloca ptr, i32 3
  %t2178 = getelementptr ptr, ptr %t2177, i32 0
  store ptr %t2174, ptr %t2178
  %t2179 = getelementptr ptr, ptr %t2177, i32 1
  store ptr %t2175, ptr %t2179
  %t2180 = getelementptr ptr, ptr %t2177, i32 2
  store ptr %t2176, ptr %t2180
  %t2181 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2168, ptr %t2172, ptr %t2177, ptr %t2181, i32 3, i32 0)
  br label %L1241
L1241:
  br label %bb124
bb124:
  store i32 124, ptr %t22
  %t2182 = load i32, ptr %t10
  %t2183 = icmp slt i32 %t2182, 0
  br i1 %t2183, label %L31240, label %arith_if_zero79
arith_if_zero79:
  %t2184 = icmp eq i32 %t2182, 0
  br i1 %t2184, label %L1240, label %L31240
L1240:
  br label %bb127
bb127:
  %t2185 = sext i32 7 to i64
  %t2186 = sub i64 %t2185, 1
  %t2187 = mul i64 %t2186, 1
  %t2188 = add i64 0, %t2187
  %t2189 = getelementptr i32, ptr %t2, i64 %t2188
  %t2190 = load i32, ptr %t2189
  store i32 %t2190, ptr %t25
  br label %L41240
L31240:
  %t2191 = load i32, ptr %t9
  %t2192 = add i32 %t2191, 1
  store i32 %t2192, ptr %t9
  br label %bb130
bb130:
  %t2193 = load i32, ptr %t6
  %t2194 = load i32, ptr %t22
  %t2195 = getelementptr [24 x i8], ptr @str21, i32 0, i32 0
  %t2196 = alloca i32, i32 1
  %t2197 = getelementptr i32, ptr %t2196, i32 0
  store i32 %t2194, ptr %t2197
  %t2198 = alloca ptr, i32 1
  %t2199 = getelementptr ptr, ptr %t2198, i32 0
  store ptr %t2197, ptr %t2199
  %t2200 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2193, ptr %t2195, ptr %t2198, ptr %t2200, i32 1, i32 0)
  br label %bb131
bb131:
  %t2201 = load i32, ptr %t10
  %t2202 = icmp slt i32 %t2201, 0
  br i1 %t2202, label %L41240, label %arith_if_zero80
arith_if_zero80:
  %t2203 = icmp eq i32 %t2201, 0
  br i1 %t2203, label %L1251, label %L41240
L41240:
  %t2204 = load i32, ptr %t25
  %t2205 = sub i32 %t2204, 9999
  %t2206 = icmp slt i32 %t2205, 0
  br i1 %t2206, label %L21240, label %arith_if_zero81
arith_if_zero81:
  %t2207 = icmp eq i32 %t2205, 0
  br i1 %t2207, label %L11240, label %L21240
L11240:
  %t2208 = load i32, ptr %t7
  %t2209 = add i32 %t2208, 1
  store i32 %t2209, ptr %t7
  br label %bb134
bb134:
  %t2210 = load i32, ptr %t6
  %t2211 = load i32, ptr %t22
  %t2212 = getelementptr [21 x i8], ptr @str16, i32 0, i32 0
  %t2213 = alloca i32, i32 1
  %t2214 = getelementptr i32, ptr %t2213, i32 0
  store i32 %t2211, ptr %t2214
  %t2215 = alloca ptr, i32 1
  %t2216 = getelementptr ptr, ptr %t2215, i32 0
  store ptr %t2214, ptr %t2216
  %t2217 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2210, ptr %t2212, ptr %t2215, ptr %t2217, i32 1, i32 0)
  br label %bb135
bb135:
  br label %L1251
L21240:
  %t2218 = load i32, ptr %t8
  %t2219 = add i32 %t2218, 1
  store i32 %t2219, ptr %t8
  br label %bb137
bb137:
  store i32 9999, ptr %t26
  %t2220 = load i32, ptr %t6
  %t2221 = load i32, ptr %t22
  %t2222 = load i32, ptr %t25
  %t2223 = load i32, ptr %t26
  %t2224 = getelementptr [46 x i8], ptr @str18, i32 0, i32 0
  %t2225 = alloca i32, i32 3
  %t2226 = getelementptr i32, ptr %t2225, i32 0
  store i32 %t2221, ptr %t2226
  %t2227 = getelementptr i32, ptr %t2225, i32 1
  store i32 %t2222, ptr %t2227
  %t2228 = getelementptr i32, ptr %t2225, i32 2
  store i32 %t2223, ptr %t2228
  %t2229 = alloca ptr, i32 3
  %t2230 = getelementptr ptr, ptr %t2229, i32 0
  store ptr %t2226, ptr %t2230
  %t2231 = getelementptr ptr, ptr %t2229, i32 1
  store ptr %t2227, ptr %t2231
  %t2232 = getelementptr ptr, ptr %t2229, i32 2
  store ptr %t2228, ptr %t2232
  %t2233 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2220, ptr %t2224, ptr %t2229, ptr %t2233, i32 3, i32 0)
  br label %L1251
L1251:
  br label %L99999
L99999:
  br label %bb141
bb141:
  %t2234 = load i32, ptr %t6
  %t2235 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2234, ptr %t2235, ptr null, ptr null, i32 0, i32 0)
  br label %bb142
bb142:
  %t2236 = load i32, ptr %t6
  %t2237 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2236, ptr %t2237, ptr null, ptr null, i32 0, i32 0)
  br label %bb143
bb143:
  %t2238 = load i32, ptr %t6
  %t2239 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2238, ptr %t2239, ptr null, ptr null, i32 0, i32 0)
  br label %bb144
bb144:
  %t2240 = load i32, ptr %t6
  %t2241 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2240, ptr %t2241, ptr null, ptr null, i32 0, i32 0)
  br label %bb145
bb145:
  %t2242 = load i32, ptr %t6
  %t2243 = getelementptr [43 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2242, ptr %t2243, ptr null, ptr null, i32 0, i32 0)
  br label %bb146
bb146:
  %t2244 = load i32, ptr %t6
  %t2245 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2244, ptr %t2245, ptr null, ptr null, i32 0, i32 0)
  br label %bb147
bb147:
  %t2246 = load i32, ptr %t6
  %t2247 = load i32, ptr %t8
  %t2248 = getelementptr [40 x i8], ptr @str24, i32 0, i32 0
  %t2249 = alloca i32, i32 1
  %t2250 = getelementptr i32, ptr %t2249, i32 0
  store i32 %t2247, ptr %t2250
  %t2251 = alloca ptr, i32 1
  %t2252 = getelementptr ptr, ptr %t2251, i32 0
  store ptr %t2250, ptr %t2252
  %t2253 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2246, ptr %t2248, ptr %t2251, ptr %t2253, i32 1, i32 0)
  br label %bb148
bb148:
  %t2254 = load i32, ptr %t6
  %t2255 = load i32, ptr %t7
  %t2256 = getelementptr [34 x i8], ptr @str25, i32 0, i32 0
  %t2257 = alloca i32, i32 1
  %t2258 = getelementptr i32, ptr %t2257, i32 0
  store i32 %t2255, ptr %t2258
  %t2259 = alloca ptr, i32 1
  %t2260 = getelementptr ptr, ptr %t2259, i32 0
  store ptr %t2258, ptr %t2260
  %t2261 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2254, ptr %t2256, ptr %t2259, ptr %t2261, i32 1, i32 0)
  br label %bb149
bb149:
  %t2262 = load i32, ptr %t6
  %t2263 = load i32, ptr %t9
  %t2264 = getelementptr [35 x i8], ptr @str26, i32 0, i32 0
  %t2265 = alloca i32, i32 1
  %t2266 = getelementptr i32, ptr %t2265, i32 0
  store i32 %t2263, ptr %t2266
  %t2267 = alloca ptr, i32 1
  %t2268 = getelementptr ptr, ptr %t2267, i32 0
  store ptr %t2266, ptr %t2268
  %t2269 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2262, ptr %t2264, ptr %t2267, ptr %t2269, i32 1, i32 0)
  br label %bb150
bb150:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
L90000:
  br label %L90002
L90002:
  br label %L90001
L90001:
  br label %L90003
L90003:
  br label %L90004
L90004:
  br label %L90005
L90005:
  br label %L90006
L90006:
  br label %L90011
L90011:
  br label %L90008
L90008:
  br label %L90009
L90009:
  br label %L90010
L90010:
  br label %L80001
L80001:
  br label %L80002
L80002:
  br label %L80003
L80003:
  br label %L80004
L80004:
  br label %L80005
L80005:
  br label %L90007
L90007:
  br label %exit
exit:
  ret void
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str2 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str3 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@str4 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@str5 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@str6 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@str7 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@str8 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM107.f\00", align 1
@str9 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str10 = private unnamed_addr constant [84 x i8] c"%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\0A%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\0A\00", align 1
@str11 = private unnamed_addr constant [28 x i8] c"iiiiiiiiiiiiiiiiiiiiiiiiiii\00", align 1
@str12 = private unnamed_addr constant [89 x i8] c"%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d\0A\00", align 1
@str13 = private unnamed_addr constant [56 x i8] c"          FILE I06 CREATED WITH 137 SEQUENTIAL RECORDS\0A\00", align 1
@str14 = private unnamed_addr constant [83 x i8] c"%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\0A%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\00", align 1
@str15 = private unnamed_addr constant [28 x i8] c"ddddddddddddddddddddddddddd\00", align 1
@str16 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str17 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str18 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str19 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str20 = private unnamed_addr constant [99 x i8] c"\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A\0A%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\0A%3d%3d%3d%3d%3d%3d%3d%3d%3d%3d\00", align 1
@str21 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@str22 = private unnamed_addr constant [88 x i8] c"%3d%2d%2d%3d%3d%3d%4d%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d%3d\0A%3d%3d\00", align 1
@str23 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM107\0A\00", align 1
@str24 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@str25 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@str26 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm107_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare i32 @col6forge_formatted_read_core(i32, ptr, ptr, ptr, i32, i32)
declare void @llvm.trap()
declare void @col6forge_clear_runtime_source_context()
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare i32 @col6forge_rewind(i32)
