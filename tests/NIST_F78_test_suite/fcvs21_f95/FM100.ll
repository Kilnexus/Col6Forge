; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM100.f"
@fmt_fm100_77701 = private unnamed_addr constant [242 x i8] c"%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm100_77702 = private unnamed_addr constant [69 x i8] c"          PREMATURE EOF ONLY %3d RECORDS LUN %2d OUT OF %3d RECORDS\0A\00", align 1
@fmt_fm100_77703 = private unnamed_addr constant [45 x i8] c"          FILE ON LUN %2d OK... %3d RECORDS\0A\00", align 1
@fmt_fm100_77704 = private unnamed_addr constant [58 x i8] c"          FILE ON LUN %2d TOO LONG MORE THAN %3d RECORDS\0A\00", align 1
@fmt_fm100_77705 = private unnamed_addr constant [243 x i8] c" %1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm100_77706 = private unnamed_addr constant [55 x i8] c"          FILE I06 CREATED WITH 31 SEQUENTIAL RECORDS\0A\00", align 1
@fmt_fm100_77751 = private unnamed_addr constant [92 x i8] c"%3d%2d%2d%3d%3d%3d%4d%1d%1d%1d%1d%1d%1d%1d%1d%1d%1d%2d%2d%3d%3d%4d%4d%4d%4d%4d%5d%5d%5d%5d\0A\00", align 1
@fmt_fm100_90000 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm100_90002 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm100_90001 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm100_90003 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm100_90004 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm100_90005 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm100_90006 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm100_90011 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm100_90008 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@fmt_fm100_90009 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@fmt_fm100_90010 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
@fmt_fm100_80001 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm100_80002 = private unnamed_addr constant [21 x i8] c"     %5d       FAIL\0A\00", align 1
@fmt_fm100_80003 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@fmt_fm100_80004 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm100_80005 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm100_90007 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM100\0A\00", align 1
define void @fm100_() {
entry:
  %t0 = alloca i32, i32 30
  %t1 = alloca i8, i32 136
  %t2 = alloca i8
  %t3 = alloca i32
  %t4 = alloca i32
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
  %t27 = alloca i32
  %t28 = alloca i32
  %t29 = alloca i32
  %t30 = alloca i32
  %t31 = alloca i32
  %t32 = alloca i32
  %t33 = alloca i32
  %t34 = alloca i32
  %t35 = alloca i32
  %t36 = alloca i32
  %t37 = alloca i32
  %t38 = alloca i32
  %t39 = alloca i32
  %t40 = alloca i32
  %t41 = alloca i32
  %t42 = alloca i32
  %t43 = alloca i32
  %t44 = alloca i32
  %t45 = alloca i32
  %t46 = alloca i32
  br label %bb0
bb0:
  %t47 = alloca i8
  %t48 = getelementptr i8, ptr %t47, i32 0
  store i8 57, ptr %t48
  %t49 = alloca i32
  store i32 0, ptr %t49
  br label %str_loop_cond0
str_loop_cond0:
  %t50 = load i32, ptr %t49
  %t51 = icmp slt i32 %t50, 1
  br i1 %t51, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t52 = icmp slt i32 %t50, 1
  br i1 %t52, label %str_copy2, label %str_pad3
str_copy2:
  %t53 = getelementptr i8, ptr %t47, i32 %t50
  %t54 = load i8, ptr %t53
  %t55 = getelementptr i8, ptr %t2, i32 %t50
  store i8 %t54, ptr %t55
  br label %str_loop_inc4
str_pad3:
  %t56 = getelementptr i8, ptr %t2, i32 %t50
  store i8 32, ptr %t56
  br label %str_loop_inc4
str_loop_inc4:
  %t57 = add i32 %t50, 1
  store i32 %t57, ptr %t49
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
  br label %bb8
bb8:
  store i32 5, ptr %t3
  store i32 6, ptr %t4
  store i32 0, ptr %t5
  store i32 0, ptr %t6
  store i32 0, ptr %t7
  store i32 0, ptr %t8
  %t58 = load i32, ptr %t4
  %t59 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t58, ptr %t59, ptr null, ptr null, i32 0, i32 0)
  br label %bb15
bb15:
  %t60 = load i32, ptr %t4
  %t61 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t60, ptr %t61, ptr null, ptr null, i32 0, i32 0)
  br label %bb16
bb16:
  %t62 = load i32, ptr %t4
  %t63 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t62, ptr %t63, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t64 = load i32, ptr %t4
  %t65 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t64, ptr %t65, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t66 = load i32, ptr %t4
  %t67 = getelementptr [35 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t66, ptr %t67, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t68 = load i32, ptr %t4
  %t69 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t68, ptr %t69, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t70 = load i32, ptr %t4
  %t71 = getelementptr [51 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t70, ptr %t71, ptr null, ptr null, i32 0, i32 0)
  br label %bb21
bb21:
  %t72 = load i32, ptr %t4
  %t73 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t72, ptr %t73, ptr null, ptr null, i32 0, i32 0)
  br label %bb22
bb22:
  %t74 = load i32, ptr %t4
  %t75 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t74, ptr %t75, ptr null, ptr null, i32 0, i32 0)
  br label %bb23
bb23:
  %t76 = load i32, ptr %t4
  %t77 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t76, ptr %t77, ptr null, ptr null, i32 0, i32 0)
  br label %bb24
bb24:
  %t78 = load i32, ptr %t4
  %t79 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t78, ptr %t79, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t80 = load i32, ptr %t4
  %t81 = getelementptr [54 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t80, ptr %t81, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t82 = load i32, ptr %t4
  %t83 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t82, ptr %t83, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t84 = load i32, ptr %t4
  %t85 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t84, ptr %t85, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  store i32 7, ptr %t9
  store i32 100, ptr %t10
  store i32 01, ptr %t11
  %t86 = load i32, ptr %t9
  store i32 %t86, ptr %t12
  store i32 31, ptr %t13
  store i32 80, ptr %t14
  store i32 0000, ptr %t15
  store i32 1, ptr %t16
  store i32 2, ptr %t17
  store i32 3, ptr %t18
  store i32 4, ptr %t19
  store i32 5, ptr %t20
  store i32 6, ptr %t21
  store i32 7, ptr %t22
  store i32 8, ptr %t23
  store i32 9, ptr %t24
  store i32 0, ptr %t25
  store i32 21, ptr %t26
  store i32 22, ptr %t27
  store i32 512, ptr %t28
  store i32 9995, ptr %t29
  store i32 9996, ptr %t30
  store i32 9997, ptr %t31
  store i32 9998, ptr %t32
  store i32 9999, ptr %t33
  store i32 32764, ptr %t34
  store i32 32765, ptr %t35
  store i32 32766, ptr %t36
  store i32 32767, ptr %t37
  br label %do_prelude6
do_prelude6:
  store i32 1, ptr %t38
  %t87 = icmp sle i32 1, 31
  %t88 = icmp ne i32 1, 0
  br i1 %t88, label %do_trip_range9, label %do_trip_zero_step10
do_trip_zero_step10:
  %t89 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t89, i32 171, i32 7)
  %t90 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t90)
  call void @llvm.trap()
  unreachable
do_trip_range9:
  br i1 %t87, label %do_trip_calc7, label %do_trip_empty8
do_trip_calc7:
  %t91 = sub i32 31, 1
  %t92 = add i32 %t91, 1
  %t93 = sdiv i32 %t92, 1
  %t94 = sext i32 %t93 to i64
  br label %do_trip_done11
do_trip_empty8:
  br label %do_trip_done11
do_trip_done11:
  %t95 = phi i64 [ %t94, %do_trip_calc7 ], [ 0, %do_trip_empty8 ]
  br label %do_test12
do_test12:
  %t96 = phi i64 [ 0, %do_trip_done11 ], [ %t97, %do_inc13 ]
  %t98 = icmp slt i64 %t96, %t95
  br i1 %t98, label %bb58, label %bb62
bb58:
  %t99 = load i32, ptr %t38
  store i32 %t99, ptr %t39
  %t100 = load i32, ptr %t38
  %t101 = icmp eq i32 %t100, 31
  br i1 %t101, label %if_then14, label %bb60
if_then14:
  store i32 9999, ptr %t15
  br label %bb60
bb60:
  %t102 = load i32, ptr %t9
  %t103 = load i32, ptr %t10
  %t104 = load i32, ptr %t11
  %t105 = load i32, ptr %t12
  %t106 = load i32, ptr %t38
  %t107 = load i32, ptr %t13
  %t108 = load i32, ptr %t14
  %t109 = load i32, ptr %t15
  %t110 = load i32, ptr %t16
  %t111 = load i32, ptr %t17
  %t112 = load i32, ptr %t18
  %t113 = load i32, ptr %t19
  %t114 = load i32, ptr %t20
  %t115 = load i32, ptr %t21
  %t116 = load i32, ptr %t22
  %t117 = load i32, ptr %t23
  %t118 = load i32, ptr %t24
  %t119 = load i32, ptr %t25
  %t120 = load i32, ptr %t26
  %t121 = load i32, ptr %t27
  %t122 = load i32, ptr %t39
  %t123 = load i32, ptr %t28
  %t124 = load i32, ptr %t29
  %t125 = load i32, ptr %t30
  %t126 = load i32, ptr %t31
  %t127 = load i32, ptr %t32
  %t128 = load i32, ptr %t33
  %t129 = load i32, ptr %t34
  %t130 = load i32, ptr %t35
  %t131 = load i32, ptr %t36
  %t132 = load i32, ptr %t37
  %t133 = getelementptr [92 x i8], ptr @str10, i32 0, i32 0
  %t134 = alloca i32, i32 30
  %t135 = getelementptr i32, ptr %t134, i32 0
  store i32 %t103, ptr %t135
  %t136 = getelementptr i32, ptr %t134, i32 1
  store i32 %t104, ptr %t136
  %t137 = getelementptr i32, ptr %t134, i32 2
  store i32 %t105, ptr %t137
  %t138 = getelementptr i32, ptr %t134, i32 3
  store i32 %t106, ptr %t138
  %t139 = getelementptr i32, ptr %t134, i32 4
  store i32 %t107, ptr %t139
  %t140 = getelementptr i32, ptr %t134, i32 5
  store i32 %t108, ptr %t140
  %t141 = getelementptr i32, ptr %t134, i32 6
  store i32 %t109, ptr %t141
  %t142 = getelementptr i32, ptr %t134, i32 7
  store i32 %t110, ptr %t142
  %t143 = getelementptr i32, ptr %t134, i32 8
  store i32 %t111, ptr %t143
  %t144 = getelementptr i32, ptr %t134, i32 9
  store i32 %t112, ptr %t144
  %t145 = getelementptr i32, ptr %t134, i32 10
  store i32 %t113, ptr %t145
  %t146 = getelementptr i32, ptr %t134, i32 11
  store i32 %t114, ptr %t146
  %t147 = getelementptr i32, ptr %t134, i32 12
  store i32 %t115, ptr %t147
  %t148 = getelementptr i32, ptr %t134, i32 13
  store i32 %t116, ptr %t148
  %t149 = getelementptr i32, ptr %t134, i32 14
  store i32 %t117, ptr %t149
  %t150 = getelementptr i32, ptr %t134, i32 15
  store i32 %t118, ptr %t150
  %t151 = getelementptr i32, ptr %t134, i32 16
  store i32 %t119, ptr %t151
  %t152 = getelementptr i32, ptr %t134, i32 17
  store i32 %t120, ptr %t152
  %t153 = getelementptr i32, ptr %t134, i32 18
  store i32 %t121, ptr %t153
  %t154 = getelementptr i32, ptr %t134, i32 19
  store i32 %t122, ptr %t154
  %t155 = getelementptr i32, ptr %t134, i32 20
  store i32 %t123, ptr %t155
  %t156 = getelementptr i32, ptr %t134, i32 21
  store i32 %t124, ptr %t156
  %t157 = getelementptr i32, ptr %t134, i32 22
  store i32 %t125, ptr %t157
  %t158 = getelementptr i32, ptr %t134, i32 23
  store i32 %t126, ptr %t158
  %t159 = getelementptr i32, ptr %t134, i32 24
  store i32 %t127, ptr %t159
  %t160 = getelementptr i32, ptr %t134, i32 25
  store i32 %t128, ptr %t160
  %t161 = getelementptr i32, ptr %t134, i32 26
  store i32 %t129, ptr %t161
  %t162 = getelementptr i32, ptr %t134, i32 27
  store i32 %t130, ptr %t162
  %t163 = getelementptr i32, ptr %t134, i32 28
  store i32 %t131, ptr %t163
  %t164 = getelementptr i32, ptr %t134, i32 29
  store i32 %t132, ptr %t164
  %t165 = alloca ptr, i32 30
  %t166 = getelementptr ptr, ptr %t165, i32 0
  store ptr %t135, ptr %t166
  %t167 = getelementptr ptr, ptr %t165, i32 1
  store ptr %t136, ptr %t167
  %t168 = getelementptr ptr, ptr %t165, i32 2
  store ptr %t137, ptr %t168
  %t169 = getelementptr ptr, ptr %t165, i32 3
  store ptr %t138, ptr %t169
  %t170 = getelementptr ptr, ptr %t165, i32 4
  store ptr %t139, ptr %t170
  %t171 = getelementptr ptr, ptr %t165, i32 5
  store ptr %t140, ptr %t171
  %t172 = getelementptr ptr, ptr %t165, i32 6
  store ptr %t141, ptr %t172
  %t173 = getelementptr ptr, ptr %t165, i32 7
  store ptr %t142, ptr %t173
  %t174 = getelementptr ptr, ptr %t165, i32 8
  store ptr %t143, ptr %t174
  %t175 = getelementptr ptr, ptr %t165, i32 9
  store ptr %t144, ptr %t175
  %t176 = getelementptr ptr, ptr %t165, i32 10
  store ptr %t145, ptr %t176
  %t177 = getelementptr ptr, ptr %t165, i32 11
  store ptr %t146, ptr %t177
  %t178 = getelementptr ptr, ptr %t165, i32 12
  store ptr %t147, ptr %t178
  %t179 = getelementptr ptr, ptr %t165, i32 13
  store ptr %t148, ptr %t179
  %t180 = getelementptr ptr, ptr %t165, i32 14
  store ptr %t149, ptr %t180
  %t181 = getelementptr ptr, ptr %t165, i32 15
  store ptr %t150, ptr %t181
  %t182 = getelementptr ptr, ptr %t165, i32 16
  store ptr %t151, ptr %t182
  %t183 = getelementptr ptr, ptr %t165, i32 17
  store ptr %t152, ptr %t183
  %t184 = getelementptr ptr, ptr %t165, i32 18
  store ptr %t153, ptr %t184
  %t185 = getelementptr ptr, ptr %t165, i32 19
  store ptr %t154, ptr %t185
  %t186 = getelementptr ptr, ptr %t165, i32 20
  store ptr %t155, ptr %t186
  %t187 = getelementptr ptr, ptr %t165, i32 21
  store ptr %t156, ptr %t187
  %t188 = getelementptr ptr, ptr %t165, i32 22
  store ptr %t157, ptr %t188
  %t189 = getelementptr ptr, ptr %t165, i32 23
  store ptr %t158, ptr %t189
  %t190 = getelementptr ptr, ptr %t165, i32 24
  store ptr %t159, ptr %t190
  %t191 = getelementptr ptr, ptr %t165, i32 25
  store ptr %t160, ptr %t191
  %t192 = getelementptr ptr, ptr %t165, i32 26
  store ptr %t161, ptr %t192
  %t193 = getelementptr ptr, ptr %t165, i32 27
  store ptr %t162, ptr %t193
  %t194 = getelementptr ptr, ptr %t165, i32 28
  store ptr %t163, ptr %t194
  %t195 = getelementptr ptr, ptr %t165, i32 29
  store ptr %t164, ptr %t195
  %t196 = getelementptr [31 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t102, ptr %t133, ptr %t165, ptr %t196, i32 30, i32 0)
  br label %L12
L12:
  br label %do_inc13
do_inc13:
  %t197 = load i32, ptr %t38
  %t198 = add i32 %t197, 1
  store i32 %t198, ptr %t38
  %t97 = add i64 %t96, 1
  br label %do_test12
bb62:
  %t199 = load i32, ptr %t4
  %t200 = getelementptr [55 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t199, ptr %t200, ptr null, ptr null, i32 0, i32 0)
  br label %bb63
bb63:
  %t201 = load i32, ptr %t9
  %t202 = call i32 @col6forge_rewind(i32 %t201)
  br label %bb64
bb64:
  store i32 1, ptr %t40
  store i32 1, ptr %t41
  %t203 = load i32, ptr %t9
  %t204 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t204, i32 197, i32 7)
  %t205 = getelementptr i32, ptr %t0, i32 0
  %t206 = getelementptr i32, ptr %t0, i32 1
  %t207 = getelementptr i32, ptr %t0, i32 2
  %t208 = getelementptr i32, ptr %t0, i32 3
  %t209 = getelementptr i32, ptr %t0, i32 4
  %t210 = getelementptr i32, ptr %t0, i32 5
  %t211 = getelementptr i32, ptr %t0, i32 6
  %t212 = getelementptr i32, ptr %t0, i32 7
  %t213 = getelementptr i32, ptr %t0, i32 8
  %t214 = getelementptr i32, ptr %t0, i32 9
  %t215 = getelementptr i32, ptr %t0, i32 10
  %t216 = getelementptr i32, ptr %t0, i32 11
  %t217 = getelementptr i32, ptr %t0, i32 12
  %t218 = getelementptr i32, ptr %t0, i32 13
  %t219 = getelementptr i32, ptr %t0, i32 14
  %t220 = getelementptr i32, ptr %t0, i32 15
  %t221 = getelementptr i32, ptr %t0, i32 16
  %t222 = getelementptr i32, ptr %t0, i32 17
  %t223 = getelementptr i32, ptr %t0, i32 18
  %t224 = getelementptr i32, ptr %t0, i32 19
  %t225 = getelementptr i32, ptr %t0, i32 20
  %t226 = getelementptr i32, ptr %t0, i32 21
  %t227 = getelementptr i32, ptr %t0, i32 22
  %t228 = getelementptr i32, ptr %t0, i32 23
  %t229 = getelementptr i32, ptr %t0, i32 24
  %t230 = getelementptr i32, ptr %t0, i32 25
  %t231 = getelementptr i32, ptr %t0, i32 26
  %t232 = getelementptr i32, ptr %t0, i32 27
  %t233 = getelementptr i32, ptr %t0, i32 28
  %t234 = getelementptr i32, ptr %t0, i32 29
  %t235 = getelementptr [91 x i8], ptr @str13, i32 0, i32 0
  %t236 = alloca ptr, i32 30
  %t237 = getelementptr ptr, ptr %t236, i32 0
  store ptr %t205, ptr %t237
  %t238 = getelementptr ptr, ptr %t236, i32 1
  store ptr %t206, ptr %t238
  %t239 = getelementptr ptr, ptr %t236, i32 2
  store ptr %t207, ptr %t239
  %t240 = getelementptr ptr, ptr %t236, i32 3
  store ptr %t208, ptr %t240
  %t241 = getelementptr ptr, ptr %t236, i32 4
  store ptr %t209, ptr %t241
  %t242 = getelementptr ptr, ptr %t236, i32 5
  store ptr %t210, ptr %t242
  %t243 = getelementptr ptr, ptr %t236, i32 6
  store ptr %t211, ptr %t243
  %t244 = getelementptr ptr, ptr %t236, i32 7
  store ptr %t212, ptr %t244
  %t245 = getelementptr ptr, ptr %t236, i32 8
  store ptr %t213, ptr %t245
  %t246 = getelementptr ptr, ptr %t236, i32 9
  store ptr %t214, ptr %t246
  %t247 = getelementptr ptr, ptr %t236, i32 10
  store ptr %t215, ptr %t247
  %t248 = getelementptr ptr, ptr %t236, i32 11
  store ptr %t216, ptr %t248
  %t249 = getelementptr ptr, ptr %t236, i32 12
  store ptr %t217, ptr %t249
  %t250 = getelementptr ptr, ptr %t236, i32 13
  store ptr %t218, ptr %t250
  %t251 = getelementptr ptr, ptr %t236, i32 14
  store ptr %t219, ptr %t251
  %t252 = getelementptr ptr, ptr %t236, i32 15
  store ptr %t220, ptr %t252
  %t253 = getelementptr ptr, ptr %t236, i32 16
  store ptr %t221, ptr %t253
  %t254 = getelementptr ptr, ptr %t236, i32 17
  store ptr %t222, ptr %t254
  %t255 = getelementptr ptr, ptr %t236, i32 18
  store ptr %t223, ptr %t255
  %t256 = getelementptr ptr, ptr %t236, i32 19
  store ptr %t224, ptr %t256
  %t257 = getelementptr ptr, ptr %t236, i32 20
  store ptr %t225, ptr %t257
  %t258 = getelementptr ptr, ptr %t236, i32 21
  store ptr %t226, ptr %t258
  %t259 = getelementptr ptr, ptr %t236, i32 22
  store ptr %t227, ptr %t259
  %t260 = getelementptr ptr, ptr %t236, i32 23
  store ptr %t228, ptr %t260
  %t261 = getelementptr ptr, ptr %t236, i32 24
  store ptr %t229, ptr %t261
  %t262 = getelementptr ptr, ptr %t236, i32 25
  store ptr %t230, ptr %t262
  %t263 = getelementptr ptr, ptr %t236, i32 26
  store ptr %t231, ptr %t263
  %t264 = getelementptr ptr, ptr %t236, i32 27
  store ptr %t232, ptr %t264
  %t265 = getelementptr ptr, ptr %t236, i32 28
  store ptr %t233, ptr %t265
  %t266 = getelementptr ptr, ptr %t236, i32 29
  store ptr %t234, ptr %t266
  %t267 = getelementptr [31 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t203, ptr %t235, ptr %t236, ptr %t267, i32 30, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb67
bb67:
  br label %do_prelude15
do_prelude15:
  store i32 1, ptr %t42
  %t268 = icmp sle i32 1, 8
  %t269 = icmp ne i32 1, 0
  br i1 %t269, label %do_trip_range18, label %do_trip_zero_step19
do_trip_zero_step19:
  %t270 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t270, i32 199, i32 7)
  %t271 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t271)
  call void @llvm.trap()
  unreachable
do_trip_range18:
  br i1 %t268, label %do_trip_calc16, label %do_trip_empty17
do_trip_calc16:
  %t272 = sub i32 8, 1
  %t273 = add i32 %t272, 1
  %t274 = sdiv i32 %t273, 1
  %t275 = sext i32 %t274 to i64
  br label %do_trip_done20
do_trip_empty17:
  br label %do_trip_done20
do_trip_done20:
  %t276 = phi i64 [ %t275, %do_trip_calc16 ], [ 0, %do_trip_empty17 ]
  br label %do_test21
do_test21:
  %t277 = phi i64 [ 0, %do_trip_done20 ], [ %t278, %do_inc22 ]
  %t279 = icmp slt i64 %t277, %t276
  br i1 %t279, label %bb68, label %bb91
bb68:
  store i32 0, ptr %t43
  %t280 = sext i32 4 to i64
  %t281 = sub i64 %t280, 1
  %t282 = mul i64 %t281, 1
  %t283 = add i64 0, %t282
  %t284 = getelementptr i32, ptr %t0, i64 %t283
  %t285 = load i32, ptr %t284
  %t286 = load i32, ptr %t41
  %t287 = icmp eq i32 %t285, %t286
  br i1 %t287, label %if_then23, label %bb70
if_then23:
  %t288 = load i32, ptr %t43
  %t289 = add i32 %t288, 1
  store i32 %t289, ptr %t43
  br label %bb70
bb70:
  %t290 = sext i32 8 to i64
  %t291 = sub i64 %t290, 1
  %t292 = mul i64 %t291, 1
  %t293 = add i64 0, %t292
  %t294 = getelementptr i32, ptr %t0, i64 %t293
  %t295 = load i32, ptr %t294
  %t296 = load i32, ptr %t16
  %t297 = icmp eq i32 %t295, %t296
  br i1 %t297, label %if_then24, label %bb71
if_then24:
  %t298 = load i32, ptr %t43
  %t299 = add i32 %t298, 1
  store i32 %t299, ptr %t43
  br label %bb71
bb71:
  %t300 = sext i32 18 to i64
  %t301 = sub i64 %t300, 1
  %t302 = mul i64 %t301, 1
  %t303 = add i64 0, %t302
  %t304 = getelementptr i32, ptr %t0, i64 %t303
  %t305 = load i32, ptr %t304
  %t306 = load i32, ptr %t26
  %t307 = icmp eq i32 %t305, %t306
  br i1 %t307, label %if_then25, label %bb72
if_then25:
  %t308 = load i32, ptr %t43
  %t309 = add i32 %t308, 1
  store i32 %t309, ptr %t43
  br label %bb72
bb72:
  %t310 = sext i32 20 to i64
  %t311 = sub i64 %t310, 1
  %t312 = mul i64 %t311, 1
  %t313 = add i64 0, %t312
  %t314 = getelementptr i32, ptr %t0, i64 %t313
  %t315 = load i32, ptr %t314
  %t316 = load i32, ptr %t41
  %t317 = icmp eq i32 %t315, %t316
  br i1 %t317, label %if_then26, label %bb73
if_then26:
  %t318 = load i32, ptr %t43
  %t319 = add i32 %t318, 1
  store i32 %t319, ptr %t43
  br label %bb73
bb73:
  %t320 = sext i32 26 to i64
  %t321 = sub i64 %t320, 1
  %t322 = mul i64 %t321, 1
  %t323 = add i64 0, %t322
  %t324 = getelementptr i32, ptr %t0, i64 %t323
  %t325 = load i32, ptr %t324
  %t326 = load i32, ptr %t33
  %t327 = icmp eq i32 %t325, %t326
  br i1 %t327, label %if_then27, label %bb74
if_then27:
  %t328 = load i32, ptr %t43
  %t329 = add i32 %t328, 1
  store i32 %t329, ptr %t43
  br label %bb74
bb74:
  %t330 = sext i32 30 to i64
  %t331 = sub i64 %t330, 1
  %t332 = mul i64 %t331, 1
  %t333 = add i64 0, %t332
  %t334 = getelementptr i32, ptr %t0, i64 %t333
  %t335 = load i32, ptr %t334
  %t336 = load i32, ptr %t37
  %t337 = icmp eq i32 %t335, %t336
  br i1 %t337, label %if_then28, label %bb75
if_then28:
  %t338 = load i32, ptr %t43
  %t339 = add i32 %t338, 1
  store i32 %t339, ptr %t43
  br label %bb75
bb75:
  %t340 = load i32, ptr %t43
  %t341 = sub i32 %t340, 6
  %t342 = icmp slt i32 %t341, 0
  br i1 %t342, label %L20010, label %arith_if_zero29
arith_if_zero29:
  %t343 = icmp eq i32 %t341, 0
  br i1 %t343, label %L10010, label %L20010
L10010:
  %t344 = load i32, ptr %t5
  %t345 = add i32 %t344, 1
  store i32 %t345, ptr %t5
  br label %bb77
bb77:
  %t346 = load i32, ptr %t4
  %t347 = load i32, ptr %t40
  %t348 = getelementptr [21 x i8], ptr @str15, i32 0, i32 0
  %t349 = alloca i32, i32 1
  %t350 = getelementptr i32, ptr %t349, i32 0
  store i32 %t347, ptr %t350
  %t351 = alloca ptr, i32 1
  %t352 = getelementptr ptr, ptr %t351, i32 0
  store ptr %t350, ptr %t352
  %t353 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t346, ptr %t348, ptr %t351, ptr %t353, i32 1, i32 0)
  br label %bb78
bb78:
  br label %L21
L20010:
  %t354 = load i32, ptr %t6
  %t355 = add i32 %t354, 1
  store i32 %t355, ptr %t6
  br label %bb80
bb80:
  %t356 = load i32, ptr %t43
  store i32 %t356, ptr %t44
  store i32 6, ptr %t45
  %t357 = load i32, ptr %t4
  %t358 = load i32, ptr %t40
  %t359 = load i32, ptr %t44
  %t360 = load i32, ptr %t45
  %t361 = getelementptr [46 x i8], ptr @str17, i32 0, i32 0
  %t362 = alloca i32, i32 3
  %t363 = getelementptr i32, ptr %t362, i32 0
  store i32 %t358, ptr %t363
  %t364 = getelementptr i32, ptr %t362, i32 1
  store i32 %t359, ptr %t364
  %t365 = getelementptr i32, ptr %t362, i32 2
  store i32 %t360, ptr %t365
  %t366 = alloca ptr, i32 3
  %t367 = getelementptr ptr, ptr %t366, i32 0
  store ptr %t363, ptr %t367
  %t368 = getelementptr ptr, ptr %t366, i32 1
  store ptr %t364, ptr %t368
  %t369 = getelementptr ptr, ptr %t366, i32 2
  store ptr %t365, ptr %t369
  %t370 = getelementptr [4 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t357, ptr %t361, ptr %t366, ptr %t370, i32 3, i32 0)
  br label %L21
L21:
  br label %bb84
bb84:
  %t371 = load i32, ptr %t40
  %t372 = add i32 %t371, 1
  store i32 %t372, ptr %t40
  %t373 = load i32, ptr %t40
  %t374 = icmp eq i32 %t373, 9
  br i1 %t374, label %if_then30, label %bb86
if_then30:
  br label %L91
bb86:
  br label %do_prelude31
do_prelude31:
  store i32 1, ptr %t46
  %t375 = icmp sle i32 1, 4
  %t376 = icmp ne i32 1, 0
  br i1 %t376, label %do_trip_range34, label %do_trip_zero_step35
do_trip_zero_step35:
  %t377 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t377, i32 231, i32 7)
  %t378 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t378)
  call void @llvm.trap()
  unreachable
do_trip_range34:
  br i1 %t375, label %do_trip_calc32, label %do_trip_empty33
do_trip_calc32:
  %t379 = sub i32 4, 1
  %t380 = add i32 %t379, 1
  %t381 = sdiv i32 %t380, 1
  %t382 = sext i32 %t381 to i64
  br label %do_trip_done36
do_trip_empty33:
  br label %do_trip_done36
do_trip_done36:
  %t383 = phi i64 [ %t382, %do_trip_calc32 ], [ 0, %do_trip_empty33 ]
  br label %do_test37
do_test37:
  %t384 = phi i64 [ 0, %do_trip_done36 ], [ %t385, %do_inc38 ]
  %t386 = icmp slt i64 %t384, %t383
  br i1 %t386, label %bb87, label %bb89
bb87:
  %t387 = load i32, ptr %t9
  %t388 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t388, i32 232, i32 7)
  %t389 = getelementptr i32, ptr %t0, i32 0
  %t390 = getelementptr i32, ptr %t0, i32 1
  %t391 = getelementptr i32, ptr %t0, i32 2
  %t392 = getelementptr i32, ptr %t0, i32 3
  %t393 = getelementptr i32, ptr %t0, i32 4
  %t394 = getelementptr i32, ptr %t0, i32 5
  %t395 = getelementptr i32, ptr %t0, i32 6
  %t396 = getelementptr i32, ptr %t0, i32 7
  %t397 = getelementptr i32, ptr %t0, i32 8
  %t398 = getelementptr i32, ptr %t0, i32 9
  %t399 = getelementptr i32, ptr %t0, i32 10
  %t400 = getelementptr i32, ptr %t0, i32 11
  %t401 = getelementptr i32, ptr %t0, i32 12
  %t402 = getelementptr i32, ptr %t0, i32 13
  %t403 = getelementptr i32, ptr %t0, i32 14
  %t404 = getelementptr i32, ptr %t0, i32 15
  %t405 = getelementptr i32, ptr %t0, i32 16
  %t406 = getelementptr i32, ptr %t0, i32 17
  %t407 = getelementptr i32, ptr %t0, i32 18
  %t408 = getelementptr i32, ptr %t0, i32 19
  %t409 = getelementptr i32, ptr %t0, i32 20
  %t410 = getelementptr i32, ptr %t0, i32 21
  %t411 = getelementptr i32, ptr %t0, i32 22
  %t412 = getelementptr i32, ptr %t0, i32 23
  %t413 = getelementptr i32, ptr %t0, i32 24
  %t414 = getelementptr i32, ptr %t0, i32 25
  %t415 = getelementptr i32, ptr %t0, i32 26
  %t416 = getelementptr i32, ptr %t0, i32 27
  %t417 = getelementptr i32, ptr %t0, i32 28
  %t418 = getelementptr i32, ptr %t0, i32 29
  %t419 = getelementptr [91 x i8], ptr @str13, i32 0, i32 0
  %t420 = alloca ptr, i32 30
  %t421 = getelementptr ptr, ptr %t420, i32 0
  store ptr %t389, ptr %t421
  %t422 = getelementptr ptr, ptr %t420, i32 1
  store ptr %t390, ptr %t422
  %t423 = getelementptr ptr, ptr %t420, i32 2
  store ptr %t391, ptr %t423
  %t424 = getelementptr ptr, ptr %t420, i32 3
  store ptr %t392, ptr %t424
  %t425 = getelementptr ptr, ptr %t420, i32 4
  store ptr %t393, ptr %t425
  %t426 = getelementptr ptr, ptr %t420, i32 5
  store ptr %t394, ptr %t426
  %t427 = getelementptr ptr, ptr %t420, i32 6
  store ptr %t395, ptr %t427
  %t428 = getelementptr ptr, ptr %t420, i32 7
  store ptr %t396, ptr %t428
  %t429 = getelementptr ptr, ptr %t420, i32 8
  store ptr %t397, ptr %t429
  %t430 = getelementptr ptr, ptr %t420, i32 9
  store ptr %t398, ptr %t430
  %t431 = getelementptr ptr, ptr %t420, i32 10
  store ptr %t399, ptr %t431
  %t432 = getelementptr ptr, ptr %t420, i32 11
  store ptr %t400, ptr %t432
  %t433 = getelementptr ptr, ptr %t420, i32 12
  store ptr %t401, ptr %t433
  %t434 = getelementptr ptr, ptr %t420, i32 13
  store ptr %t402, ptr %t434
  %t435 = getelementptr ptr, ptr %t420, i32 14
  store ptr %t403, ptr %t435
  %t436 = getelementptr ptr, ptr %t420, i32 15
  store ptr %t404, ptr %t436
  %t437 = getelementptr ptr, ptr %t420, i32 16
  store ptr %t405, ptr %t437
  %t438 = getelementptr ptr, ptr %t420, i32 17
  store ptr %t406, ptr %t438
  %t439 = getelementptr ptr, ptr %t420, i32 18
  store ptr %t407, ptr %t439
  %t440 = getelementptr ptr, ptr %t420, i32 19
  store ptr %t408, ptr %t440
  %t441 = getelementptr ptr, ptr %t420, i32 20
  store ptr %t409, ptr %t441
  %t442 = getelementptr ptr, ptr %t420, i32 21
  store ptr %t410, ptr %t442
  %t443 = getelementptr ptr, ptr %t420, i32 22
  store ptr %t411, ptr %t443
  %t444 = getelementptr ptr, ptr %t420, i32 23
  store ptr %t412, ptr %t444
  %t445 = getelementptr ptr, ptr %t420, i32 24
  store ptr %t413, ptr %t445
  %t446 = getelementptr ptr, ptr %t420, i32 25
  store ptr %t414, ptr %t446
  %t447 = getelementptr ptr, ptr %t420, i32 26
  store ptr %t415, ptr %t447
  %t448 = getelementptr ptr, ptr %t420, i32 27
  store ptr %t416, ptr %t448
  %t449 = getelementptr ptr, ptr %t420, i32 28
  store ptr %t417, ptr %t449
  %t450 = getelementptr ptr, ptr %t420, i32 29
  store ptr %t418, ptr %t450
  %t451 = getelementptr [31 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t387, ptr %t419, ptr %t420, ptr %t451, i32 30, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %L22
L22:
  br label %do_inc38
do_inc38:
  %t452 = load i32, ptr %t46
  %t453 = add i32 %t452, 1
  store i32 %t453, ptr %t46
  %t385 = add i64 %t384, 1
  br label %do_test37
bb89:
  %t454 = load i32, ptr %t41
  %t455 = add i32 %t454, 4
  store i32 %t455, ptr %t41
  br label %L23
L23:
  br label %do_inc22
do_inc22:
  %t456 = load i32, ptr %t42
  %t457 = add i32 %t456, 1
  store i32 %t457, ptr %t42
  %t278 = add i64 %t277, 1
  br label %do_test21
bb91:
  %t458 = load i32, ptr %t8
  %t459 = icmp slt i32 %t458, 0
  br i1 %t459, label %L30010, label %arith_if_zero39
arith_if_zero39:
  %t460 = icmp eq i32 %t458, 0
  br i1 %t460, label %L91, label %L30010
L30010:
  %t461 = load i32, ptr %t7
  %t462 = add i32 %t461, 1
  store i32 %t462, ptr %t7
  br label %bb93
bb93:
  %t463 = load i32, ptr %t4
  %t464 = load i32, ptr %t40
  %t465 = getelementptr [24 x i8], ptr @str19, i32 0, i32 0
  %t466 = alloca i32, i32 1
  %t467 = getelementptr i32, ptr %t466, i32 0
  store i32 %t464, ptr %t467
  %t468 = alloca ptr, i32 1
  %t469 = getelementptr ptr, ptr %t468, i32 0
  store ptr %t467, ptr %t469
  %t470 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t463, ptr %t465, ptr %t468, ptr %t470, i32 1, i32 0)
  br label %L91
L91:
  br label %bb95
bb95:
  store i32 9, ptr %t40
  %t471 = load i32, ptr %t8
  %t472 = icmp slt i32 %t471, 0
  br i1 %t472, label %L30090, label %arith_if_zero40
arith_if_zero40:
  %t473 = icmp eq i32 %t471, 0
  br i1 %t473, label %L90, label %L30090
L90:
  br label %bb98
bb98:
  %t474 = load i32, ptr %t9
  %t475 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t475, i32 249, i32 7)
  %t476 = getelementptr i32, ptr %t0, i32 0
  %t477 = getelementptr i32, ptr %t0, i32 1
  %t478 = getelementptr i32, ptr %t0, i32 2
  %t479 = getelementptr i32, ptr %t0, i32 3
  %t480 = getelementptr i32, ptr %t0, i32 4
  %t481 = getelementptr i32, ptr %t0, i32 5
  %t482 = getelementptr i32, ptr %t0, i32 6
  %t483 = getelementptr i32, ptr %t0, i32 7
  %t484 = getelementptr i32, ptr %t0, i32 8
  %t485 = getelementptr i32, ptr %t0, i32 9
  %t486 = getelementptr i32, ptr %t0, i32 10
  %t487 = getelementptr i32, ptr %t0, i32 11
  %t488 = getelementptr i32, ptr %t0, i32 12
  %t489 = getelementptr i32, ptr %t0, i32 13
  %t490 = getelementptr i32, ptr %t0, i32 14
  %t491 = getelementptr i32, ptr %t0, i32 15
  %t492 = getelementptr i32, ptr %t0, i32 16
  %t493 = getelementptr i32, ptr %t0, i32 17
  %t494 = getelementptr i32, ptr %t0, i32 18
  %t495 = getelementptr i32, ptr %t0, i32 19
  %t496 = getelementptr i32, ptr %t0, i32 20
  %t497 = getelementptr i32, ptr %t0, i32 21
  %t498 = getelementptr i32, ptr %t0, i32 22
  %t499 = getelementptr i32, ptr %t0, i32 23
  %t500 = getelementptr i32, ptr %t0, i32 24
  %t501 = getelementptr i32, ptr %t0, i32 25
  %t502 = getelementptr i32, ptr %t0, i32 26
  %t503 = getelementptr i32, ptr %t0, i32 27
  %t504 = getelementptr i32, ptr %t0, i32 28
  %t505 = getelementptr i32, ptr %t0, i32 29
  %t506 = getelementptr [91 x i8], ptr @str13, i32 0, i32 0
  %t507 = alloca ptr, i32 30
  %t508 = getelementptr ptr, ptr %t507, i32 0
  store ptr %t476, ptr %t508
  %t509 = getelementptr ptr, ptr %t507, i32 1
  store ptr %t477, ptr %t509
  %t510 = getelementptr ptr, ptr %t507, i32 2
  store ptr %t478, ptr %t510
  %t511 = getelementptr ptr, ptr %t507, i32 3
  store ptr %t479, ptr %t511
  %t512 = getelementptr ptr, ptr %t507, i32 4
  store ptr %t480, ptr %t512
  %t513 = getelementptr ptr, ptr %t507, i32 5
  store ptr %t481, ptr %t513
  %t514 = getelementptr ptr, ptr %t507, i32 6
  store ptr %t482, ptr %t514
  %t515 = getelementptr ptr, ptr %t507, i32 7
  store ptr %t483, ptr %t515
  %t516 = getelementptr ptr, ptr %t507, i32 8
  store ptr %t484, ptr %t516
  %t517 = getelementptr ptr, ptr %t507, i32 9
  store ptr %t485, ptr %t517
  %t518 = getelementptr ptr, ptr %t507, i32 10
  store ptr %t486, ptr %t518
  %t519 = getelementptr ptr, ptr %t507, i32 11
  store ptr %t487, ptr %t519
  %t520 = getelementptr ptr, ptr %t507, i32 12
  store ptr %t488, ptr %t520
  %t521 = getelementptr ptr, ptr %t507, i32 13
  store ptr %t489, ptr %t521
  %t522 = getelementptr ptr, ptr %t507, i32 14
  store ptr %t490, ptr %t522
  %t523 = getelementptr ptr, ptr %t507, i32 15
  store ptr %t491, ptr %t523
  %t524 = getelementptr ptr, ptr %t507, i32 16
  store ptr %t492, ptr %t524
  %t525 = getelementptr ptr, ptr %t507, i32 17
  store ptr %t493, ptr %t525
  %t526 = getelementptr ptr, ptr %t507, i32 18
  store ptr %t494, ptr %t526
  %t527 = getelementptr ptr, ptr %t507, i32 19
  store ptr %t495, ptr %t527
  %t528 = getelementptr ptr, ptr %t507, i32 20
  store ptr %t496, ptr %t528
  %t529 = getelementptr ptr, ptr %t507, i32 21
  store ptr %t497, ptr %t529
  %t530 = getelementptr ptr, ptr %t507, i32 22
  store ptr %t498, ptr %t530
  %t531 = getelementptr ptr, ptr %t507, i32 23
  store ptr %t499, ptr %t531
  %t532 = getelementptr ptr, ptr %t507, i32 24
  store ptr %t500, ptr %t532
  %t533 = getelementptr ptr, ptr %t507, i32 25
  store ptr %t501, ptr %t533
  %t534 = getelementptr ptr, ptr %t507, i32 26
  store ptr %t502, ptr %t534
  %t535 = getelementptr ptr, ptr %t507, i32 27
  store ptr %t503, ptr %t535
  %t536 = getelementptr ptr, ptr %t507, i32 28
  store ptr %t504, ptr %t536
  %t537 = getelementptr ptr, ptr %t507, i32 29
  store ptr %t505, ptr %t537
  %t538 = getelementptr [31 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t474, ptr %t506, ptr %t507, ptr %t538, i32 30, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb99
bb99:
  %t539 = sext i32 4 to i64
  %t540 = sub i64 %t539, 1
  %t541 = mul i64 %t540, 1
  %t542 = add i64 0, %t541
  %t543 = getelementptr i32, ptr %t0, i64 %t542
  %t544 = load i32, ptr %t543
  store i32 %t544, ptr %t44
  br label %L40090
L30090:
  %t545 = load i32, ptr %t7
  %t546 = add i32 %t545, 1
  store i32 %t546, ptr %t7
  br label %bb102
bb102:
  %t547 = load i32, ptr %t4
  %t548 = load i32, ptr %t40
  %t549 = getelementptr [24 x i8], ptr @str19, i32 0, i32 0
  %t550 = alloca i32, i32 1
  %t551 = getelementptr i32, ptr %t550, i32 0
  store i32 %t548, ptr %t551
  %t552 = alloca ptr, i32 1
  %t553 = getelementptr ptr, ptr %t552, i32 0
  store ptr %t551, ptr %t553
  %t554 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t547, ptr %t549, ptr %t552, ptr %t554, i32 1, i32 0)
  br label %bb103
bb103:
  %t555 = load i32, ptr %t8
  %t556 = icmp slt i32 %t555, 0
  br i1 %t556, label %L40090, label %arith_if_zero41
arith_if_zero41:
  %t557 = icmp eq i32 %t555, 0
  br i1 %t557, label %L101, label %L40090
L40090:
  %t558 = load i32, ptr %t44
  %t559 = sub i32 %t558, 30
  %t560 = icmp slt i32 %t559, 0
  br i1 %t560, label %L20090, label %arith_if_zero42
arith_if_zero42:
  %t561 = icmp eq i32 %t559, 0
  br i1 %t561, label %L10090, label %L20090
L10090:
  %t562 = load i32, ptr %t5
  %t563 = add i32 %t562, 1
  store i32 %t563, ptr %t5
  br label %bb106
bb106:
  %t564 = load i32, ptr %t4
  %t565 = load i32, ptr %t40
  %t566 = getelementptr [21 x i8], ptr @str15, i32 0, i32 0
  %t567 = alloca i32, i32 1
  %t568 = getelementptr i32, ptr %t567, i32 0
  store i32 %t565, ptr %t568
  %t569 = alloca ptr, i32 1
  %t570 = getelementptr ptr, ptr %t569, i32 0
  store ptr %t568, ptr %t570
  %t571 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t564, ptr %t566, ptr %t569, ptr %t571, i32 1, i32 0)
  br label %bb107
bb107:
  br label %L101
L20090:
  %t572 = load i32, ptr %t6
  %t573 = add i32 %t572, 1
  store i32 %t573, ptr %t6
  br label %bb109
bb109:
  store i32 30, ptr %t45
  %t574 = load i32, ptr %t4
  %t575 = load i32, ptr %t40
  %t576 = load i32, ptr %t44
  %t577 = load i32, ptr %t45
  %t578 = getelementptr [46 x i8], ptr @str17, i32 0, i32 0
  %t579 = alloca i32, i32 3
  %t580 = getelementptr i32, ptr %t579, i32 0
  store i32 %t575, ptr %t580
  %t581 = getelementptr i32, ptr %t579, i32 1
  store i32 %t576, ptr %t581
  %t582 = getelementptr i32, ptr %t579, i32 2
  store i32 %t577, ptr %t582
  %t583 = alloca ptr, i32 3
  %t584 = getelementptr ptr, ptr %t583, i32 0
  store ptr %t580, ptr %t584
  %t585 = getelementptr ptr, ptr %t583, i32 1
  store ptr %t581, ptr %t585
  %t586 = getelementptr ptr, ptr %t583, i32 2
  store ptr %t582, ptr %t586
  %t587 = getelementptr [4 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t574, ptr %t578, ptr %t583, ptr %t587, i32 3, i32 0)
  br label %L101
L101:
  br label %bb112
bb112:
  store i32 10, ptr %t40
  %t588 = load i32, ptr %t8
  %t589 = icmp slt i32 %t588, 0
  br i1 %t589, label %L30100, label %arith_if_zero43
arith_if_zero43:
  %t590 = icmp eq i32 %t588, 0
  br i1 %t590, label %L100, label %L30100
L100:
  br label %bb115
bb115:
  %t591 = load i32, ptr %t9
  %t592 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t592, i32 270, i32 7)
  %t593 = getelementptr i32, ptr %t0, i32 0
  %t594 = getelementptr i32, ptr %t0, i32 1
  %t595 = getelementptr i32, ptr %t0, i32 2
  %t596 = getelementptr i32, ptr %t0, i32 3
  %t597 = getelementptr i32, ptr %t0, i32 4
  %t598 = getelementptr i32, ptr %t0, i32 5
  %t599 = getelementptr i32, ptr %t0, i32 6
  %t600 = getelementptr i32, ptr %t0, i32 7
  %t601 = getelementptr i32, ptr %t0, i32 8
  %t602 = getelementptr i32, ptr %t0, i32 9
  %t603 = getelementptr i32, ptr %t0, i32 10
  %t604 = getelementptr i32, ptr %t0, i32 11
  %t605 = getelementptr i32, ptr %t0, i32 12
  %t606 = getelementptr i32, ptr %t0, i32 13
  %t607 = getelementptr i32, ptr %t0, i32 14
  %t608 = getelementptr i32, ptr %t0, i32 15
  %t609 = getelementptr i32, ptr %t0, i32 16
  %t610 = getelementptr i32, ptr %t0, i32 17
  %t611 = getelementptr i32, ptr %t0, i32 18
  %t612 = getelementptr i32, ptr %t0, i32 19
  %t613 = getelementptr i32, ptr %t0, i32 20
  %t614 = getelementptr i32, ptr %t0, i32 21
  %t615 = getelementptr i32, ptr %t0, i32 22
  %t616 = getelementptr i32, ptr %t0, i32 23
  %t617 = getelementptr i32, ptr %t0, i32 24
  %t618 = getelementptr i32, ptr %t0, i32 25
  %t619 = getelementptr i32, ptr %t0, i32 26
  %t620 = getelementptr i32, ptr %t0, i32 27
  %t621 = getelementptr i32, ptr %t0, i32 28
  %t622 = getelementptr i32, ptr %t0, i32 29
  %t623 = getelementptr [91 x i8], ptr @str13, i32 0, i32 0
  %t624 = alloca ptr, i32 30
  %t625 = getelementptr ptr, ptr %t624, i32 0
  store ptr %t593, ptr %t625
  %t626 = getelementptr ptr, ptr %t624, i32 1
  store ptr %t594, ptr %t626
  %t627 = getelementptr ptr, ptr %t624, i32 2
  store ptr %t595, ptr %t627
  %t628 = getelementptr ptr, ptr %t624, i32 3
  store ptr %t596, ptr %t628
  %t629 = getelementptr ptr, ptr %t624, i32 4
  store ptr %t597, ptr %t629
  %t630 = getelementptr ptr, ptr %t624, i32 5
  store ptr %t598, ptr %t630
  %t631 = getelementptr ptr, ptr %t624, i32 6
  store ptr %t599, ptr %t631
  %t632 = getelementptr ptr, ptr %t624, i32 7
  store ptr %t600, ptr %t632
  %t633 = getelementptr ptr, ptr %t624, i32 8
  store ptr %t601, ptr %t633
  %t634 = getelementptr ptr, ptr %t624, i32 9
  store ptr %t602, ptr %t634
  %t635 = getelementptr ptr, ptr %t624, i32 10
  store ptr %t603, ptr %t635
  %t636 = getelementptr ptr, ptr %t624, i32 11
  store ptr %t604, ptr %t636
  %t637 = getelementptr ptr, ptr %t624, i32 12
  store ptr %t605, ptr %t637
  %t638 = getelementptr ptr, ptr %t624, i32 13
  store ptr %t606, ptr %t638
  %t639 = getelementptr ptr, ptr %t624, i32 14
  store ptr %t607, ptr %t639
  %t640 = getelementptr ptr, ptr %t624, i32 15
  store ptr %t608, ptr %t640
  %t641 = getelementptr ptr, ptr %t624, i32 16
  store ptr %t609, ptr %t641
  %t642 = getelementptr ptr, ptr %t624, i32 17
  store ptr %t610, ptr %t642
  %t643 = getelementptr ptr, ptr %t624, i32 18
  store ptr %t611, ptr %t643
  %t644 = getelementptr ptr, ptr %t624, i32 19
  store ptr %t612, ptr %t644
  %t645 = getelementptr ptr, ptr %t624, i32 20
  store ptr %t613, ptr %t645
  %t646 = getelementptr ptr, ptr %t624, i32 21
  store ptr %t614, ptr %t646
  %t647 = getelementptr ptr, ptr %t624, i32 22
  store ptr %t615, ptr %t647
  %t648 = getelementptr ptr, ptr %t624, i32 23
  store ptr %t616, ptr %t648
  %t649 = getelementptr ptr, ptr %t624, i32 24
  store ptr %t617, ptr %t649
  %t650 = getelementptr ptr, ptr %t624, i32 25
  store ptr %t618, ptr %t650
  %t651 = getelementptr ptr, ptr %t624, i32 26
  store ptr %t619, ptr %t651
  %t652 = getelementptr ptr, ptr %t624, i32 27
  store ptr %t620, ptr %t652
  %t653 = getelementptr ptr, ptr %t624, i32 28
  store ptr %t621, ptr %t653
  %t654 = getelementptr ptr, ptr %t624, i32 29
  store ptr %t622, ptr %t654
  %t655 = getelementptr [31 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t591, ptr %t623, ptr %t624, ptr %t655, i32 30, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb116
bb116:
  %t656 = sext i32 4 to i64
  %t657 = sub i64 %t656, 1
  %t658 = mul i64 %t657, 1
  %t659 = add i64 0, %t658
  %t660 = getelementptr i32, ptr %t0, i64 %t659
  %t661 = load i32, ptr %t660
  store i32 %t661, ptr %t44
  br label %L40100
L30100:
  %t662 = load i32, ptr %t7
  %t663 = add i32 %t662, 1
  store i32 %t663, ptr %t7
  br label %bb119
bb119:
  %t664 = load i32, ptr %t4
  %t665 = load i32, ptr %t40
  %t666 = getelementptr [24 x i8], ptr @str19, i32 0, i32 0
  %t667 = alloca i32, i32 1
  %t668 = getelementptr i32, ptr %t667, i32 0
  store i32 %t665, ptr %t668
  %t669 = alloca ptr, i32 1
  %t670 = getelementptr ptr, ptr %t669, i32 0
  store ptr %t668, ptr %t670
  %t671 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t664, ptr %t666, ptr %t669, ptr %t671, i32 1, i32 0)
  br label %bb120
bb120:
  %t672 = load i32, ptr %t8
  %t673 = icmp slt i32 %t672, 0
  br i1 %t673, label %L40100, label %arith_if_zero44
arith_if_zero44:
  %t674 = icmp eq i32 %t672, 0
  br i1 %t674, label %L111, label %L40100
L40100:
  %t675 = load i32, ptr %t44
  %t676 = sub i32 %t675, 31
  %t677 = icmp slt i32 %t676, 0
  br i1 %t677, label %L20100, label %arith_if_zero45
arith_if_zero45:
  %t678 = icmp eq i32 %t676, 0
  br i1 %t678, label %L10100, label %L20100
L10100:
  %t679 = load i32, ptr %t5
  %t680 = add i32 %t679, 1
  store i32 %t680, ptr %t5
  br label %bb123
bb123:
  %t681 = load i32, ptr %t4
  %t682 = load i32, ptr %t40
  %t683 = getelementptr [21 x i8], ptr @str15, i32 0, i32 0
  %t684 = alloca i32, i32 1
  %t685 = getelementptr i32, ptr %t684, i32 0
  store i32 %t682, ptr %t685
  %t686 = alloca ptr, i32 1
  %t687 = getelementptr ptr, ptr %t686, i32 0
  store ptr %t685, ptr %t687
  %t688 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t681, ptr %t683, ptr %t686, ptr %t688, i32 1, i32 0)
  br label %bb124
bb124:
  br label %L111
L20100:
  %t689 = load i32, ptr %t6
  %t690 = add i32 %t689, 1
  store i32 %t690, ptr %t6
  br label %bb126
bb126:
  store i32 31, ptr %t45
  %t691 = load i32, ptr %t4
  %t692 = load i32, ptr %t40
  %t693 = load i32, ptr %t44
  %t694 = load i32, ptr %t45
  %t695 = getelementptr [46 x i8], ptr @str17, i32 0, i32 0
  %t696 = alloca i32, i32 3
  %t697 = getelementptr i32, ptr %t696, i32 0
  store i32 %t692, ptr %t697
  %t698 = getelementptr i32, ptr %t696, i32 1
  store i32 %t693, ptr %t698
  %t699 = getelementptr i32, ptr %t696, i32 2
  store i32 %t694, ptr %t699
  %t700 = alloca ptr, i32 3
  %t701 = getelementptr ptr, ptr %t700, i32 0
  store ptr %t697, ptr %t701
  %t702 = getelementptr ptr, ptr %t700, i32 1
  store ptr %t698, ptr %t702
  %t703 = getelementptr ptr, ptr %t700, i32 2
  store ptr %t699, ptr %t703
  %t704 = getelementptr [4 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t691, ptr %t695, ptr %t700, ptr %t704, i32 3, i32 0)
  br label %L111
L111:
  br label %bb129
bb129:
  store i32 11, ptr %t40
  %t705 = load i32, ptr %t8
  %t706 = icmp slt i32 %t705, 0
  br i1 %t706, label %L30110, label %arith_if_zero46
arith_if_zero46:
  %t707 = icmp eq i32 %t705, 0
  br i1 %t707, label %L110, label %L30110
L110:
  br label %bb132
bb132:
  %t708 = sext i32 7 to i64
  %t709 = sub i64 %t708, 1
  %t710 = mul i64 %t709, 1
  %t711 = add i64 0, %t710
  %t712 = getelementptr i32, ptr %t0, i64 %t711
  %t713 = load i32, ptr %t712
  store i32 %t713, ptr %t44
  br label %L40110
L30110:
  %t714 = load i32, ptr %t7
  %t715 = add i32 %t714, 1
  store i32 %t715, ptr %t7
  br label %bb135
bb135:
  %t716 = load i32, ptr %t4
  %t717 = load i32, ptr %t40
  %t718 = getelementptr [24 x i8], ptr @str19, i32 0, i32 0
  %t719 = alloca i32, i32 1
  %t720 = getelementptr i32, ptr %t719, i32 0
  store i32 %t717, ptr %t720
  %t721 = alloca ptr, i32 1
  %t722 = getelementptr ptr, ptr %t721, i32 0
  store ptr %t720, ptr %t722
  %t723 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t716, ptr %t718, ptr %t721, ptr %t723, i32 1, i32 0)
  br label %bb136
bb136:
  %t724 = load i32, ptr %t8
  %t725 = icmp slt i32 %t724, 0
  br i1 %t725, label %L40110, label %arith_if_zero47
arith_if_zero47:
  %t726 = icmp eq i32 %t724, 0
  br i1 %t726, label %L121, label %L40110
L40110:
  %t727 = load i32, ptr %t44
  %t728 = sub i32 %t727, 9999
  %t729 = icmp slt i32 %t728, 0
  br i1 %t729, label %L20110, label %arith_if_zero48
arith_if_zero48:
  %t730 = icmp eq i32 %t728, 0
  br i1 %t730, label %L10110, label %L20110
L10110:
  %t731 = load i32, ptr %t5
  %t732 = add i32 %t731, 1
  store i32 %t732, ptr %t5
  br label %bb139
bb139:
  %t733 = load i32, ptr %t4
  %t734 = load i32, ptr %t40
  %t735 = getelementptr [21 x i8], ptr @str15, i32 0, i32 0
  %t736 = alloca i32, i32 1
  %t737 = getelementptr i32, ptr %t736, i32 0
  store i32 %t734, ptr %t737
  %t738 = alloca ptr, i32 1
  %t739 = getelementptr ptr, ptr %t738, i32 0
  store ptr %t737, ptr %t739
  %t740 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t733, ptr %t735, ptr %t738, ptr %t740, i32 1, i32 0)
  br label %bb140
bb140:
  br label %L121
L20110:
  %t741 = load i32, ptr %t6
  %t742 = add i32 %t741, 1
  store i32 %t742, ptr %t6
  br label %bb142
bb142:
  store i32 9999, ptr %t45
  %t743 = load i32, ptr %t4
  %t744 = load i32, ptr %t40
  %t745 = load i32, ptr %t44
  %t746 = load i32, ptr %t45
  %t747 = getelementptr [46 x i8], ptr @str17, i32 0, i32 0
  %t748 = alloca i32, i32 3
  %t749 = getelementptr i32, ptr %t748, i32 0
  store i32 %t744, ptr %t749
  %t750 = getelementptr i32, ptr %t748, i32 1
  store i32 %t745, ptr %t750
  %t751 = getelementptr i32, ptr %t748, i32 2
  store i32 %t746, ptr %t751
  %t752 = alloca ptr, i32 3
  %t753 = getelementptr ptr, ptr %t752, i32 0
  store ptr %t749, ptr %t753
  %t754 = getelementptr ptr, ptr %t752, i32 1
  store ptr %t750, ptr %t754
  %t755 = getelementptr ptr, ptr %t752, i32 2
  store ptr %t751, ptr %t755
  %t756 = getelementptr [4 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t743, ptr %t747, ptr %t752, ptr %t756, i32 3, i32 0)
  br label %L121
L121:
  br label %L99999
L99999:
  br label %bb146
bb146:
  %t757 = load i32, ptr %t4
  %t758 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t757, ptr %t758, ptr null, ptr null, i32 0, i32 0)
  br label %bb147
bb147:
  %t759 = load i32, ptr %t4
  %t760 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t759, ptr %t760, ptr null, ptr null, i32 0, i32 0)
  br label %bb148
bb148:
  %t761 = load i32, ptr %t4
  %t762 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t761, ptr %t762, ptr null, ptr null, i32 0, i32 0)
  br label %bb149
bb149:
  %t763 = load i32, ptr %t4
  %t764 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t763, ptr %t764, ptr null, ptr null, i32 0, i32 0)
  br label %bb150
bb150:
  %t765 = load i32, ptr %t4
  %t766 = getelementptr [43 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t765, ptr %t766, ptr null, ptr null, i32 0, i32 0)
  br label %bb151
bb151:
  %t767 = load i32, ptr %t4
  %t768 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t767, ptr %t768, ptr null, ptr null, i32 0, i32 0)
  br label %bb152
bb152:
  %t769 = load i32, ptr %t4
  %t770 = load i32, ptr %t6
  %t771 = getelementptr [40 x i8], ptr @str21, i32 0, i32 0
  %t772 = alloca i32, i32 1
  %t773 = getelementptr i32, ptr %t772, i32 0
  store i32 %t770, ptr %t773
  %t774 = alloca ptr, i32 1
  %t775 = getelementptr ptr, ptr %t774, i32 0
  store ptr %t773, ptr %t775
  %t776 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t769, ptr %t771, ptr %t774, ptr %t776, i32 1, i32 0)
  br label %bb153
bb153:
  %t777 = load i32, ptr %t4
  %t778 = load i32, ptr %t5
  %t779 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t780 = alloca i32, i32 1
  %t781 = getelementptr i32, ptr %t780, i32 0
  store i32 %t778, ptr %t781
  %t782 = alloca ptr, i32 1
  %t783 = getelementptr ptr, ptr %t782, i32 0
  store ptr %t781, ptr %t783
  %t784 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t777, ptr %t779, ptr %t782, ptr %t784, i32 1, i32 0)
  br label %bb154
bb154:
  %t785 = load i32, ptr %t4
  %t786 = load i32, ptr %t7
  %t787 = getelementptr [35 x i8], ptr @str23, i32 0, i32 0
  %t788 = alloca i32, i32 1
  %t789 = getelementptr i32, ptr %t788, i32 0
  store i32 %t786, ptr %t789
  %t790 = alloca ptr, i32 1
  %t791 = getelementptr ptr, ptr %t790, i32 0
  store ptr %t789, ptr %t791
  %t792 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t785, ptr %t787, ptr %t790, ptr %t792, i32 1, i32 0)
  br label %bb155
bb155:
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
@str8 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM100.f\00", align 1
@str9 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str10 = private unnamed_addr constant [92 x i8] c"%3d%2d%2d%3d%3d%3d%4d%1d%1d%1d%1d%1d%1d%1d%1d%1d%1d%2d%2d%3d%3d%4d%4d%4d%4d%4d%5d%5d%5d%5d\0A\00", align 1
@str11 = private unnamed_addr constant [31 x i8] c"iiiiiiiiiiiiiiiiiiiiiiiiiiiiii\00", align 1
@str12 = private unnamed_addr constant [55 x i8] c"          FILE I06 CREATED WITH 31 SEQUENTIAL RECORDS\0A\00", align 1
@str13 = private unnamed_addr constant [91 x i8] c"%3d%2d%2d%3d%3d%3d%4d%1d%1d%1d%1d%1d%1d%1d%1d%1d%1d%2d%2d%3d%3d%4d%4d%4d%4d%4d%5d%5d%5d%5d\00", align 1
@str14 = private unnamed_addr constant [31 x i8] c"dddddddddddddddddddddddddddddd\00", align 1
@str15 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str16 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str17 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str18 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str19 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@str20 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM100\0A\00", align 1
@str21 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@str22 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@str23 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm100_()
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
