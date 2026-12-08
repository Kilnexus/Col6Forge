; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM256.f"
@fmt_fm256_90001 = private unnamed_addr constant [32 x i8] c"                         FM256\0A\00", align 1
@fmt_fm256_90000 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM256\0A\00", align 1
@fmt_fm256_80000 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@fmt_fm256_80002 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm256_80010 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm256_80012 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm256_80018 = private unnamed_addr constant [32 x i8] c"     %5d       FAIL  %14s %14s\0A\00", align 1
@fmt_fm256_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm256_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm256_90006 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm256_90008 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm256_90010 = private unnamed_addr constant [49 x i8] c"         FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm256_90012 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm256_90014 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm256_90016 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm256_90020 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@fmt_fm256_90022 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@fmt_fm256_90024 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define void @fm256_() {
entry:
  %t0 = alloca i32
  %t1 = alloca i32
  %t2 = alloca i32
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
  br label %bb0
bb0:
  store i32 5, ptr %t0
  store i32 6, ptr %t1
  store i32 0, ptr %t2
  store i32 0, ptr %t3
  store i32 0, ptr %t4
  store i32 0, ptr %t5
  %t21 = load i32, ptr %t1
  %t22 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t21, ptr %t22, ptr null, ptr null, i32 0, i32 0)
  br label %bb7
bb7:
  %t23 = load i32, ptr %t1
  %t24 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t23, ptr %t24, ptr null, ptr null, i32 0, i32 0)
  br label %bb8
bb8:
  %t25 = load i32, ptr %t1
  %t26 = getelementptr [35 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t25, ptr %t26, ptr null, ptr null, i32 0, i32 0)
  br label %bb9
bb9:
  %t27 = load i32, ptr %t1
  %t28 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t27, ptr %t28, ptr null, ptr null, i32 0, i32 0)
  br label %bb10
bb10:
  %t29 = load i32, ptr %t1
  %t30 = getelementptr [49 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t29, ptr %t30, ptr null, ptr null, i32 0, i32 0)
  br label %bb11
bb11:
  %t31 = load i32, ptr %t1
  %t32 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t31, ptr %t32, ptr null, ptr null, i32 0, i32 0)
  br label %bb12
bb12:
  %t33 = load i32, ptr %t1
  %t34 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t33, ptr %t34, ptr null, ptr null, i32 0, i32 0)
  br label %bb13
bb13:
  %t35 = load i32, ptr %t1
  %t36 = getelementptr [32 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t35, ptr %t36, ptr null, ptr null, i32 0, i32 0)
  br label %bb14
bb14:
  %t37 = load i32, ptr %t1
  %t38 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t37, ptr %t38, ptr null, ptr null, i32 0, i32 0)
  br label %bb15
bb15:
  %t39 = load i32, ptr %t1
  %t40 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t39, ptr %t40, ptr null, ptr null, i32 0, i32 0)
  br label %bb16
bb16:
  %t41 = load i32, ptr %t1
  %t42 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t41, ptr %t42, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t43 = load i32, ptr %t1
  %t44 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t43, ptr %t44, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  store i32 1, ptr %t6
  %t45 = load i32, ptr %t5
  %t46 = icmp slt i32 %t45, 0
  br i1 %t46, label %L30010, label %arith_if_zero0
arith_if_zero0:
  %t47 = icmp eq i32 %t45, 0
  br i1 %t47, label %L10, label %L30010
L10:
  br label %bb21
bb21:
  store i32 0, ptr %t7
  br label %do_prelude1
do_prelude1:
  store i32 1, ptr %t8
  %t48 = icmp sle i32 1, 10
  %t49 = icmp ne i32 1, 0
  br i1 %t49, label %do_trip_range4, label %do_trip_zero_step5
do_trip_zero_step5:
  %t50 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t50, i32 113, i32 7)
  %t51 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t51)
  call void @llvm.trap()
  unreachable
do_trip_range4:
  br i1 %t48, label %do_trip_calc2, label %do_trip_empty3
do_trip_calc2:
  %t52 = sub i32 10, 1
  %t53 = add i32 %t52, 1
  %t54 = sdiv i32 %t53, 1
  %t55 = sext i32 %t54 to i64
  br label %do_trip_done6
do_trip_empty3:
  br label %do_trip_done6
do_trip_done6:
  %t56 = phi i64 [ %t55, %do_trip_calc2 ], [ 0, %do_trip_empty3 ]
  br label %do_test7
do_test7:
  %t57 = phi i64 [ 0, %do_trip_done6 ], [ %t58, %do_inc8 ]
  %t59 = icmp slt i64 %t57, %t56
  br i1 %t59, label %bb23, label %bb25
bb23:
  %t60 = load i32, ptr %t7
  %t61 = add i32 %t60, 1
  store i32 %t61, ptr %t7
  br label %L12
L12:
  br label %do_inc8
do_inc8:
  %t62 = load i32, ptr %t8
  %t63 = add i32 %t62, 1
  store i32 %t63, ptr %t8
  %t58 = add i64 %t57, 1
  br label %do_test7
bb25:
  store i32 10, ptr %t9
  br label %L40010
L40010:
  %t64 = load i32, ptr %t7
  %t65 = sub i32 %t64, 10
  %t66 = icmp slt i32 %t65, 0
  br i1 %t66, label %L20010, label %arith_if_zero9
arith_if_zero9:
  %t67 = icmp eq i32 %t65, 0
  br i1 %t67, label %L10010, label %L20010
L30010:
  %t68 = load i32, ptr %t4
  %t69 = add i32 %t68, 1
  store i32 %t69, ptr %t4
  br label %bb28
bb28:
  %t70 = load i32, ptr %t1
  %t71 = load i32, ptr %t6
  %t72 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t73 = alloca i32, i32 1
  %t74 = getelementptr i32, ptr %t73, i32 0
  store i32 %t71, ptr %t74
  %t75 = alloca ptr, i32 1
  %t76 = getelementptr ptr, ptr %t75, i32 0
  store ptr %t74, ptr %t76
  %t77 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t70, ptr %t72, ptr %t75, ptr %t77, i32 1, i32 0)
  br label %bb29
bb29:
  %t78 = load i32, ptr %t5
  %t79 = icmp slt i32 %t78, 0
  br i1 %t79, label %L10010, label %arith_if_zero10
arith_if_zero10:
  %t80 = icmp eq i32 %t78, 0
  br i1 %t80, label %L21, label %L20010
L10010:
  %t81 = load i32, ptr %t2
  %t82 = add i32 %t81, 1
  store i32 %t82, ptr %t2
  br label %bb31
bb31:
  %t83 = load i32, ptr %t1
  %t84 = load i32, ptr %t6
  %t85 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t86 = alloca i32, i32 1
  %t87 = getelementptr i32, ptr %t86, i32 0
  store i32 %t84, ptr %t87
  %t88 = alloca ptr, i32 1
  %t89 = getelementptr ptr, ptr %t88, i32 0
  store ptr %t87, ptr %t89
  %t90 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t83, ptr %t85, ptr %t88, ptr %t90, i32 1, i32 0)
  br label %bb32
bb32:
  br label %L21
L20010:
  %t91 = load i32, ptr %t3
  %t92 = add i32 %t91, 1
  store i32 %t92, ptr %t3
  br label %bb34
bb34:
  %t93 = load i32, ptr %t1
  %t94 = load i32, ptr %t6
  %t95 = load i32, ptr %t7
  %t96 = load i32, ptr %t9
  %t97 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t98 = alloca i32, i32 3
  %t99 = getelementptr i32, ptr %t98, i32 0
  store i32 %t94, ptr %t99
  %t100 = getelementptr i32, ptr %t98, i32 1
  store i32 %t95, ptr %t100
  %t101 = getelementptr i32, ptr %t98, i32 2
  store i32 %t96, ptr %t101
  %t102 = alloca ptr, i32 3
  %t103 = getelementptr ptr, ptr %t102, i32 0
  store ptr %t99, ptr %t103
  %t104 = getelementptr ptr, ptr %t102, i32 1
  store ptr %t100, ptr %t104
  %t105 = getelementptr ptr, ptr %t102, i32 2
  store ptr %t101, ptr %t105
  %t106 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t93, ptr %t97, ptr %t102, ptr %t106, i32 3, i32 0)
  br label %L21
L21:
  br label %bb36
bb36:
  store i32 2, ptr %t6
  %t107 = load i32, ptr %t5
  %t108 = icmp slt i32 %t107, 0
  br i1 %t108, label %L30020, label %arith_if_zero11
arith_if_zero11:
  %t109 = icmp eq i32 %t107, 0
  br i1 %t109, label %L20, label %L30020
L20:
  br label %bb39
bb39:
  store i32 0, ptr %t7
  br label %do_prelude12
do_prelude12:
  store i32 1, ptr %t8
  %t110 = icmp sle i32 1, 10
  %t111 = icmp ne i32 1, 0
  br i1 %t111, label %do_trip_range15, label %do_trip_zero_step16
do_trip_zero_step16:
  %t112 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t112, i32 145, i32 7)
  %t113 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t113)
  call void @llvm.trap()
  unreachable
do_trip_range15:
  br i1 %t110, label %do_trip_calc13, label %do_trip_empty14
do_trip_calc13:
  %t114 = sub i32 10, 1
  %t115 = add i32 %t114, 1
  %t116 = sdiv i32 %t115, 1
  %t117 = sext i32 %t116 to i64
  br label %do_trip_done17
do_trip_empty14:
  br label %do_trip_done17
do_trip_done17:
  %t118 = phi i64 [ %t117, %do_trip_calc13 ], [ 0, %do_trip_empty14 ]
  br label %do_test18
do_test18:
  %t119 = phi i64 [ 0, %do_trip_done17 ], [ %t120, %do_inc19 ]
  %t121 = icmp slt i64 %t119, %t118
  br i1 %t121, label %bb41, label %bb43
bb41:
  %t122 = load i32, ptr %t7
  %t123 = add i32 %t122, 1
  store i32 %t123, ptr %t7
  br label %L22
L22:
  br label %do_inc19
do_inc19:
  %t124 = load i32, ptr %t8
  %t125 = add i32 %t124, 1
  store i32 %t125, ptr %t8
  %t120 = add i64 %t119, 1
  br label %do_test18
bb43:
  store i32 10, ptr %t9
  br label %L40020
L40020:
  %t126 = load i32, ptr %t7
  %t127 = sub i32 %t126, 10
  %t128 = icmp slt i32 %t127, 0
  br i1 %t128, label %L20020, label %arith_if_zero20
arith_if_zero20:
  %t129 = icmp eq i32 %t127, 0
  br i1 %t129, label %L10020, label %L20020
L30020:
  %t130 = load i32, ptr %t4
  %t131 = add i32 %t130, 1
  store i32 %t131, ptr %t4
  br label %bb46
bb46:
  %t132 = load i32, ptr %t1
  %t133 = load i32, ptr %t6
  %t134 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t135 = alloca i32, i32 1
  %t136 = getelementptr i32, ptr %t135, i32 0
  store i32 %t133, ptr %t136
  %t137 = alloca ptr, i32 1
  %t138 = getelementptr ptr, ptr %t137, i32 0
  store ptr %t136, ptr %t138
  %t139 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t132, ptr %t134, ptr %t137, ptr %t139, i32 1, i32 0)
  br label %bb47
bb47:
  %t140 = load i32, ptr %t5
  %t141 = icmp slt i32 %t140, 0
  br i1 %t141, label %L10020, label %arith_if_zero21
arith_if_zero21:
  %t142 = icmp eq i32 %t140, 0
  br i1 %t142, label %L31, label %L20020
L10020:
  %t143 = load i32, ptr %t2
  %t144 = add i32 %t143, 1
  store i32 %t144, ptr %t2
  br label %bb49
bb49:
  %t145 = load i32, ptr %t1
  %t146 = load i32, ptr %t6
  %t147 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t148 = alloca i32, i32 1
  %t149 = getelementptr i32, ptr %t148, i32 0
  store i32 %t146, ptr %t149
  %t150 = alloca ptr, i32 1
  %t151 = getelementptr ptr, ptr %t150, i32 0
  store ptr %t149, ptr %t151
  %t152 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t145, ptr %t147, ptr %t150, ptr %t152, i32 1, i32 0)
  br label %bb50
bb50:
  br label %L31
L20020:
  %t153 = load i32, ptr %t3
  %t154 = add i32 %t153, 1
  store i32 %t154, ptr %t3
  br label %bb52
bb52:
  %t155 = load i32, ptr %t1
  %t156 = load i32, ptr %t6
  %t157 = load i32, ptr %t7
  %t158 = load i32, ptr %t9
  %t159 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t160 = alloca i32, i32 3
  %t161 = getelementptr i32, ptr %t160, i32 0
  store i32 %t156, ptr %t161
  %t162 = getelementptr i32, ptr %t160, i32 1
  store i32 %t157, ptr %t162
  %t163 = getelementptr i32, ptr %t160, i32 2
  store i32 %t158, ptr %t163
  %t164 = alloca ptr, i32 3
  %t165 = getelementptr ptr, ptr %t164, i32 0
  store ptr %t161, ptr %t165
  %t166 = getelementptr ptr, ptr %t164, i32 1
  store ptr %t162, ptr %t166
  %t167 = getelementptr ptr, ptr %t164, i32 2
  store ptr %t163, ptr %t167
  %t168 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t155, ptr %t159, ptr %t164, ptr %t168, i32 3, i32 0)
  br label %L31
L31:
  br label %bb54
bb54:
  store i32 3, ptr %t6
  %t169 = load i32, ptr %t5
  %t170 = icmp slt i32 %t169, 0
  br i1 %t170, label %L30030, label %arith_if_zero22
arith_if_zero22:
  %t171 = icmp eq i32 %t169, 0
  br i1 %t171, label %L30, label %L30030
L30:
  br label %bb57
bb57:
  store i32 0, ptr %t7
  %t172 = zext i1 1 to i32
  store i32 %t172, ptr %t10
  %t173 = load i32, ptr %t10
  %t174 = trunc i32 %t173 to i1
  br i1 %t174, label %if_then23, label %bb60
if_then23:
  br label %do_prelude25
do_prelude25:
  store i32 1, ptr %t8
  %t175 = icmp sle i32 1, 10
  %t176 = icmp ne i32 1, 0
  br i1 %t176, label %do_trip_range28, label %do_trip_zero_step29
do_trip_zero_step29:
  %t177 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t177, i32 173, i32 7)
  %t178 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t178)
  call void @llvm.trap()
  unreachable
do_trip_range28:
  br i1 %t175, label %do_trip_calc26, label %do_trip_empty27
do_trip_calc26:
  %t179 = sub i32 10, 1
  %t180 = add i32 %t179, 1
  %t181 = sdiv i32 %t180, 1
  %t182 = sext i32 %t181 to i64
  br label %do_trip_done30
do_trip_empty27:
  br label %do_trip_done30
do_trip_done30:
  %t183 = phi i64 [ %t182, %do_trip_calc26 ], [ 0, %do_trip_empty27 ]
  br label %do_test31
do_test31:
  %t184 = phi i64 [ 0, %do_trip_done30 ], [ %t185, %do_inc32 ]
  %t186 = icmp slt i64 %t184, %t183
  br i1 %t186, label %if_then24, label %bb60
if_then24:
  %t187 = load i32, ptr %t7
  %t188 = add i32 %t187, 1
  store i32 %t188, ptr %t7
  br label %L32
L32:
  br label %do_inc32
do_inc32:
  %t189 = load i32, ptr %t8
  %t190 = add i32 %t189, 1
  store i32 %t190, ptr %t8
  %t185 = add i64 %t184, 1
  br label %do_test31
bb60:
  store i32 10, ptr %t9
  br label %L40030
L40030:
  %t191 = load i32, ptr %t7
  %t192 = sub i32 %t191, 10
  %t193 = icmp slt i32 %t192, 0
  br i1 %t193, label %L20030, label %arith_if_zero33
arith_if_zero33:
  %t194 = icmp eq i32 %t192, 0
  br i1 %t194, label %L10030, label %L20030
L30030:
  %t195 = load i32, ptr %t4
  %t196 = add i32 %t195, 1
  store i32 %t196, ptr %t4
  br label %bb63
bb63:
  %t197 = load i32, ptr %t1
  %t198 = load i32, ptr %t6
  %t199 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t200 = alloca i32, i32 1
  %t201 = getelementptr i32, ptr %t200, i32 0
  store i32 %t198, ptr %t201
  %t202 = alloca ptr, i32 1
  %t203 = getelementptr ptr, ptr %t202, i32 0
  store ptr %t201, ptr %t203
  %t204 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t197, ptr %t199, ptr %t202, ptr %t204, i32 1, i32 0)
  br label %bb64
bb64:
  %t205 = load i32, ptr %t5
  %t206 = icmp slt i32 %t205, 0
  br i1 %t206, label %L10030, label %arith_if_zero34
arith_if_zero34:
  %t207 = icmp eq i32 %t205, 0
  br i1 %t207, label %L41, label %L20030
L10030:
  %t208 = load i32, ptr %t2
  %t209 = add i32 %t208, 1
  store i32 %t209, ptr %t2
  br label %bb66
bb66:
  %t210 = load i32, ptr %t1
  %t211 = load i32, ptr %t6
  %t212 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t213 = alloca i32, i32 1
  %t214 = getelementptr i32, ptr %t213, i32 0
  store i32 %t211, ptr %t214
  %t215 = alloca ptr, i32 1
  %t216 = getelementptr ptr, ptr %t215, i32 0
  store ptr %t214, ptr %t216
  %t217 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t210, ptr %t212, ptr %t215, ptr %t217, i32 1, i32 0)
  br label %bb67
bb67:
  br label %L41
L20030:
  %t218 = load i32, ptr %t3
  %t219 = add i32 %t218, 1
  store i32 %t219, ptr %t3
  br label %bb69
bb69:
  %t220 = load i32, ptr %t1
  %t221 = load i32, ptr %t6
  %t222 = load i32, ptr %t7
  %t223 = load i32, ptr %t9
  %t224 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t225 = alloca i32, i32 3
  %t226 = getelementptr i32, ptr %t225, i32 0
  store i32 %t221, ptr %t226
  %t227 = getelementptr i32, ptr %t225, i32 1
  store i32 %t222, ptr %t227
  %t228 = getelementptr i32, ptr %t225, i32 2
  store i32 %t223, ptr %t228
  %t229 = alloca ptr, i32 3
  %t230 = getelementptr ptr, ptr %t229, i32 0
  store ptr %t226, ptr %t230
  %t231 = getelementptr ptr, ptr %t229, i32 1
  store ptr %t227, ptr %t231
  %t232 = getelementptr ptr, ptr %t229, i32 2
  store ptr %t228, ptr %t232
  %t233 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t220, ptr %t224, ptr %t229, ptr %t233, i32 3, i32 0)
  br label %L41
L41:
  br label %bb71
bb71:
  store i32 4, ptr %t6
  %t234 = load i32, ptr %t5
  %t235 = icmp slt i32 %t234, 0
  br i1 %t235, label %L30040, label %arith_if_zero35
arith_if_zero35:
  %t236 = icmp eq i32 %t234, 0
  br i1 %t236, label %L40, label %L30040
L40:
  br label %bb74
bb74:
  store i32 0, ptr %t7
  %t237 = zext i1 0 to i32
  store i32 %t237, ptr %t10
  %t238 = zext i1 1 to i32
  store i32 %t238, ptr %t11
  %t239 = load i32, ptr %t10
  %t240 = trunc i32 %t239 to i1
  br i1 %t240, label %if_then36, label %if_else37
if_then36:
  store i32 32000, ptr %t7
  br label %bb78
if_else37:
  %t241 = load i32, ptr %t11
  %t242 = trunc i32 %t241 to i1
  br i1 %t242, label %if_then38, label %bb78
if_then38:
  br label %do_prelude40
do_prelude40:
  store i32 1, ptr %t8
  %t243 = icmp sle i32 1, 5
  %t244 = icmp ne i32 1, 0
  br i1 %t244, label %do_trip_range43, label %do_trip_zero_step44
do_trip_zero_step44:
  %t245 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t245, i32 205, i32 7)
  %t246 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t246)
  call void @llvm.trap()
  unreachable
do_trip_range43:
  br i1 %t243, label %do_trip_calc41, label %do_trip_empty42
do_trip_calc41:
  %t247 = sub i32 5, 1
  %t248 = add i32 %t247, 1
  %t249 = sdiv i32 %t248, 1
  %t250 = sext i32 %t249 to i64
  br label %do_trip_done45
do_trip_empty42:
  br label %do_trip_done45
do_trip_done45:
  %t251 = phi i64 [ %t250, %do_trip_calc41 ], [ 0, %do_trip_empty42 ]
  br label %do_test46
do_test46:
  %t252 = phi i64 [ 0, %do_trip_done45 ], [ %t253, %do_inc47 ]
  %t254 = icmp slt i64 %t252, %t251
  br i1 %t254, label %if_then39, label %bb78
if_then39:
  %t255 = load i32, ptr %t7
  %t256 = add i32 %t255, 1
  store i32 %t256, ptr %t7
  br label %L42
L42:
  br label %do_inc47
do_inc47:
  %t257 = load i32, ptr %t8
  %t258 = add i32 %t257, 1
  store i32 %t258, ptr %t8
  %t253 = add i64 %t252, 1
  br label %do_test46
bb78:
  store i32 5, ptr %t9
  br label %L40040
L40040:
  %t259 = load i32, ptr %t7
  %t260 = sub i32 %t259, 5
  %t261 = icmp slt i32 %t260, 0
  br i1 %t261, label %L20040, label %arith_if_zero48
arith_if_zero48:
  %t262 = icmp eq i32 %t260, 0
  br i1 %t262, label %L10040, label %L20040
L30040:
  %t263 = load i32, ptr %t4
  %t264 = add i32 %t263, 1
  store i32 %t264, ptr %t4
  br label %bb81
bb81:
  %t265 = load i32, ptr %t1
  %t266 = load i32, ptr %t6
  %t267 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t268 = alloca i32, i32 1
  %t269 = getelementptr i32, ptr %t268, i32 0
  store i32 %t266, ptr %t269
  %t270 = alloca ptr, i32 1
  %t271 = getelementptr ptr, ptr %t270, i32 0
  store ptr %t269, ptr %t271
  %t272 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t265, ptr %t267, ptr %t270, ptr %t272, i32 1, i32 0)
  br label %bb82
bb82:
  %t273 = load i32, ptr %t5
  %t274 = icmp slt i32 %t273, 0
  br i1 %t274, label %L10040, label %arith_if_zero49
arith_if_zero49:
  %t275 = icmp eq i32 %t273, 0
  br i1 %t275, label %L51, label %L20040
L10040:
  %t276 = load i32, ptr %t2
  %t277 = add i32 %t276, 1
  store i32 %t277, ptr %t2
  br label %bb84
bb84:
  %t278 = load i32, ptr %t1
  %t279 = load i32, ptr %t6
  %t280 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t281 = alloca i32, i32 1
  %t282 = getelementptr i32, ptr %t281, i32 0
  store i32 %t279, ptr %t282
  %t283 = alloca ptr, i32 1
  %t284 = getelementptr ptr, ptr %t283, i32 0
  store ptr %t282, ptr %t284
  %t285 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t278, ptr %t280, ptr %t283, ptr %t285, i32 1, i32 0)
  br label %bb85
bb85:
  br label %L51
L20040:
  %t286 = load i32, ptr %t3
  %t287 = add i32 %t286, 1
  store i32 %t287, ptr %t3
  br label %bb87
bb87:
  %t288 = load i32, ptr %t1
  %t289 = load i32, ptr %t6
  %t290 = load i32, ptr %t7
  %t291 = load i32, ptr %t9
  %t292 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t293 = alloca i32, i32 3
  %t294 = getelementptr i32, ptr %t293, i32 0
  store i32 %t289, ptr %t294
  %t295 = getelementptr i32, ptr %t293, i32 1
  store i32 %t290, ptr %t295
  %t296 = getelementptr i32, ptr %t293, i32 2
  store i32 %t291, ptr %t296
  %t297 = alloca ptr, i32 3
  %t298 = getelementptr ptr, ptr %t297, i32 0
  store ptr %t294, ptr %t298
  %t299 = getelementptr ptr, ptr %t297, i32 1
  store ptr %t295, ptr %t299
  %t300 = getelementptr ptr, ptr %t297, i32 2
  store ptr %t296, ptr %t300
  %t301 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t288, ptr %t292, ptr %t297, ptr %t301, i32 3, i32 0)
  br label %L51
L51:
  br label %bb89
bb89:
  store i32 5, ptr %t6
  %t302 = load i32, ptr %t5
  %t303 = icmp slt i32 %t302, 0
  br i1 %t303, label %L30050, label %arith_if_zero50
arith_if_zero50:
  %t304 = icmp eq i32 %t302, 0
  br i1 %t304, label %L50, label %L30050
L50:
  br label %bb92
bb92:
  store i32 0, ptr %t7
  %t305 = zext i1 0 to i32
  store i32 %t305, ptr %t10
  %t306 = zext i1 0 to i32
  store i32 %t306, ptr %t11
  %t307 = load i32, ptr %t10
  %t308 = trunc i32 %t307 to i1
  br i1 %t308, label %if_then51, label %if_else52
if_then51:
  store i32 100, ptr %t7
  br label %bb96
if_else52:
  %t309 = load i32, ptr %t11
  %t310 = trunc i32 %t309 to i1
  br i1 %t310, label %if_then53, label %if_else54
if_then53:
  store i32 1000, ptr %t7
  br label %bb96
if_else54:
  br label %do_prelude56
do_prelude56:
  store i32 1, ptr %t8
  %t311 = icmp sle i32 1, 3
  %t312 = icmp ne i32 1, 0
  br i1 %t312, label %do_trip_range59, label %do_trip_zero_step60
do_trip_zero_step60:
  %t313 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t313, i32 239, i32 7)
  %t314 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t314)
  call void @llvm.trap()
  unreachable
do_trip_range59:
  br i1 %t311, label %do_trip_calc57, label %do_trip_empty58
do_trip_calc57:
  %t315 = sub i32 3, 1
  %t316 = add i32 %t315, 1
  %t317 = sdiv i32 %t316, 1
  %t318 = sext i32 %t317 to i64
  br label %do_trip_done61
do_trip_empty58:
  br label %do_trip_done61
do_trip_done61:
  %t319 = phi i64 [ %t318, %do_trip_calc57 ], [ 0, %do_trip_empty58 ]
  br label %do_test62
do_test62:
  %t320 = phi i64 [ 0, %do_trip_done61 ], [ %t321, %do_inc63 ]
  %t322 = icmp slt i64 %t320, %t319
  br i1 %t322, label %if_else55, label %bb96
if_else55:
  %t323 = load i32, ptr %t7
  %t324 = add i32 %t323, 1
  store i32 %t324, ptr %t7
  br label %L52
L52:
  br label %do_inc63
do_inc63:
  %t325 = load i32, ptr %t8
  %t326 = add i32 %t325, 1
  store i32 %t326, ptr %t8
  %t321 = add i64 %t320, 1
  br label %do_test62
bb96:
  store i32 3, ptr %t9
  br label %L40050
L40050:
  %t327 = load i32, ptr %t7
  %t328 = sub i32 %t327, 3
  %t329 = icmp slt i32 %t328, 0
  br i1 %t329, label %L20050, label %arith_if_zero64
arith_if_zero64:
  %t330 = icmp eq i32 %t328, 0
  br i1 %t330, label %L10050, label %L20050
L30050:
  %t331 = load i32, ptr %t4
  %t332 = add i32 %t331, 1
  store i32 %t332, ptr %t4
  br label %bb99
bb99:
  %t333 = load i32, ptr %t1
  %t334 = load i32, ptr %t6
  %t335 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t336 = alloca i32, i32 1
  %t337 = getelementptr i32, ptr %t336, i32 0
  store i32 %t334, ptr %t337
  %t338 = alloca ptr, i32 1
  %t339 = getelementptr ptr, ptr %t338, i32 0
  store ptr %t337, ptr %t339
  %t340 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t333, ptr %t335, ptr %t338, ptr %t340, i32 1, i32 0)
  br label %bb100
bb100:
  %t341 = load i32, ptr %t5
  %t342 = icmp slt i32 %t341, 0
  br i1 %t342, label %L10050, label %arith_if_zero65
arith_if_zero65:
  %t343 = icmp eq i32 %t341, 0
  br i1 %t343, label %L61, label %L20050
L10050:
  %t344 = load i32, ptr %t2
  %t345 = add i32 %t344, 1
  store i32 %t345, ptr %t2
  br label %bb102
bb102:
  %t346 = load i32, ptr %t1
  %t347 = load i32, ptr %t6
  %t348 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t349 = alloca i32, i32 1
  %t350 = getelementptr i32, ptr %t349, i32 0
  store i32 %t347, ptr %t350
  %t351 = alloca ptr, i32 1
  %t352 = getelementptr ptr, ptr %t351, i32 0
  store ptr %t350, ptr %t352
  %t353 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t346, ptr %t348, ptr %t351, ptr %t353, i32 1, i32 0)
  br label %bb103
bb103:
  br label %L61
L20050:
  %t354 = load i32, ptr %t3
  %t355 = add i32 %t354, 1
  store i32 %t355, ptr %t3
  br label %bb105
bb105:
  %t356 = load i32, ptr %t1
  %t357 = load i32, ptr %t6
  %t358 = load i32, ptr %t7
  %t359 = load i32, ptr %t9
  %t360 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t361 = alloca i32, i32 3
  %t362 = getelementptr i32, ptr %t361, i32 0
  store i32 %t357, ptr %t362
  %t363 = getelementptr i32, ptr %t361, i32 1
  store i32 %t358, ptr %t363
  %t364 = getelementptr i32, ptr %t361, i32 2
  store i32 %t359, ptr %t364
  %t365 = alloca ptr, i32 3
  %t366 = getelementptr ptr, ptr %t365, i32 0
  store ptr %t362, ptr %t366
  %t367 = getelementptr ptr, ptr %t365, i32 1
  store ptr %t363, ptr %t367
  %t368 = getelementptr ptr, ptr %t365, i32 2
  store ptr %t364, ptr %t368
  %t369 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t356, ptr %t360, ptr %t365, ptr %t369, i32 3, i32 0)
  br label %L61
L61:
  br label %bb107
bb107:
  store i32 6, ptr %t6
  %t370 = load i32, ptr %t5
  %t371 = icmp slt i32 %t370, 0
  br i1 %t371, label %L30060, label %arith_if_zero66
arith_if_zero66:
  %t372 = icmp eq i32 %t370, 0
  br i1 %t372, label %L60, label %L30060
L60:
  br label %bb110
bb110:
  store i32 1, ptr %t7
  br label %do_prelude67
do_prelude67:
  store i32 3, ptr %t8
  %t373 = icmp sle i32 3, 5
  %t374 = icmp ne i32 1, 0
  br i1 %t374, label %do_trip_range70, label %do_trip_zero_step71
do_trip_zero_step71:
  %t375 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t375, i32 266, i32 7)
  %t376 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t376)
  call void @llvm.trap()
  unreachable
do_trip_range70:
  br i1 %t373, label %do_trip_calc68, label %do_trip_empty69
do_trip_calc68:
  %t377 = sub i32 5, 3
  %t378 = add i32 %t377, 1
  %t379 = sdiv i32 %t378, 1
  %t380 = sext i32 %t379 to i64
  br label %do_trip_done72
do_trip_empty69:
  br label %do_trip_done72
do_trip_done72:
  %t381 = phi i64 [ %t380, %do_trip_calc68 ], [ 0, %do_trip_empty69 ]
  br label %do_test73
do_test73:
  %t382 = phi i64 [ 0, %do_trip_done72 ], [ %t383, %do_inc74 ]
  %t384 = icmp slt i64 %t382, %t381
  br i1 %t384, label %bb112, label %bb114
bb112:
  %t385 = load i32, ptr %t8
  %t386 = icmp sle i32 %t385, 3
  br i1 %t386, label %if_then75, label %if_else76
if_then75:
  %t387 = load i32, ptr %t7
  %t388 = mul i32 %t387, 2
  store i32 %t388, ptr %t7
  br label %L62
if_else76:
  %t389 = load i32, ptr %t8
  %t390 = icmp sgt i32 %t389, 3
  %t391 = load i32, ptr %t8
  %t392 = icmp slt i32 %t391, 5
  %t393 = and i1 %t390, %t392
  br i1 %t393, label %if_then77, label %if_else78
if_then77:
  %t394 = load i32, ptr %t7
  %t395 = mul i32 %t394, 3
  store i32 %t395, ptr %t7
  br label %L62
if_else78:
  %t396 = load i32, ptr %t7
  %t397 = mul i32 %t396, 5
  store i32 %t397, ptr %t7
  br label %L62
L62:
  br label %do_inc74
do_inc74:
  %t398 = load i32, ptr %t8
  %t399 = add i32 %t398, 1
  store i32 %t399, ptr %t8
  %t383 = add i64 %t382, 1
  br label %do_test73
bb114:
  store i32 30, ptr %t9
  br label %L40060
L40060:
  %t400 = load i32, ptr %t7
  %t401 = sub i32 %t400, 30
  %t402 = icmp slt i32 %t401, 0
  br i1 %t402, label %L20060, label %arith_if_zero79
arith_if_zero79:
  %t403 = icmp eq i32 %t401, 0
  br i1 %t403, label %L10060, label %L20060
L30060:
  %t404 = load i32, ptr %t4
  %t405 = add i32 %t404, 1
  store i32 %t405, ptr %t4
  br label %bb117
bb117:
  %t406 = load i32, ptr %t1
  %t407 = load i32, ptr %t6
  %t408 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t409 = alloca i32, i32 1
  %t410 = getelementptr i32, ptr %t409, i32 0
  store i32 %t407, ptr %t410
  %t411 = alloca ptr, i32 1
  %t412 = getelementptr ptr, ptr %t411, i32 0
  store ptr %t410, ptr %t412
  %t413 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t406, ptr %t408, ptr %t411, ptr %t413, i32 1, i32 0)
  br label %bb118
bb118:
  %t414 = load i32, ptr %t5
  %t415 = icmp slt i32 %t414, 0
  br i1 %t415, label %L10060, label %arith_if_zero80
arith_if_zero80:
  %t416 = icmp eq i32 %t414, 0
  br i1 %t416, label %L71, label %L20060
L10060:
  %t417 = load i32, ptr %t2
  %t418 = add i32 %t417, 1
  store i32 %t418, ptr %t2
  br label %bb120
bb120:
  %t419 = load i32, ptr %t1
  %t420 = load i32, ptr %t6
  %t421 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t422 = alloca i32, i32 1
  %t423 = getelementptr i32, ptr %t422, i32 0
  store i32 %t420, ptr %t423
  %t424 = alloca ptr, i32 1
  %t425 = getelementptr ptr, ptr %t424, i32 0
  store ptr %t423, ptr %t425
  %t426 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t419, ptr %t421, ptr %t424, ptr %t426, i32 1, i32 0)
  br label %bb121
bb121:
  br label %L71
L20060:
  %t427 = load i32, ptr %t3
  %t428 = add i32 %t427, 1
  store i32 %t428, ptr %t3
  br label %bb123
bb123:
  %t429 = load i32, ptr %t1
  %t430 = load i32, ptr %t6
  %t431 = load i32, ptr %t7
  %t432 = load i32, ptr %t9
  %t433 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t434 = alloca i32, i32 3
  %t435 = getelementptr i32, ptr %t434, i32 0
  store i32 %t430, ptr %t435
  %t436 = getelementptr i32, ptr %t434, i32 1
  store i32 %t431, ptr %t436
  %t437 = getelementptr i32, ptr %t434, i32 2
  store i32 %t432, ptr %t437
  %t438 = alloca ptr, i32 3
  %t439 = getelementptr ptr, ptr %t438, i32 0
  store ptr %t435, ptr %t439
  %t440 = getelementptr ptr, ptr %t438, i32 1
  store ptr %t436, ptr %t440
  %t441 = getelementptr ptr, ptr %t438, i32 2
  store ptr %t437, ptr %t441
  %t442 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t429, ptr %t433, ptr %t438, ptr %t442, i32 3, i32 0)
  br label %L71
L71:
  br label %bb125
bb125:
  store i32 7, ptr %t6
  %t443 = load i32, ptr %t5
  %t444 = icmp slt i32 %t443, 0
  br i1 %t444, label %L30070, label %arith_if_zero81
arith_if_zero81:
  %t445 = icmp eq i32 %t443, 0
  br i1 %t445, label %L70, label %L30070
L70:
  br label %bb128
bb128:
  store i32 0, ptr %t7
  store i32 0, ptr %t12
  br label %do_prelude82
do_prelude82:
  store i32 100, ptr %t8
  %t446 = icmp sle i32 100, 105
  %t447 = icmp ne i32 2, 0
  br i1 %t447, label %do_trip_range85, label %do_trip_zero_step86
do_trip_zero_step86:
  %t448 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t448, i32 309, i32 7)
  %t449 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t449)
  call void @llvm.trap()
  unreachable
do_trip_range85:
  br i1 %t446, label %do_trip_calc83, label %do_trip_empty84
do_trip_calc83:
  %t450 = sub i32 105, 100
  %t451 = add i32 %t450, 2
  %t452 = sdiv i32 %t451, 2
  %t453 = sext i32 %t452 to i64
  br label %do_trip_done87
do_trip_empty84:
  br label %do_trip_done87
do_trip_done87:
  %t454 = phi i64 [ %t453, %do_trip_calc83 ], [ 0, %do_trip_empty84 ]
  br label %do_test88
do_test88:
  %t455 = phi i64 [ 0, %do_trip_done87 ], [ %t456, %do_inc89 ]
  %t457 = icmp slt i64 %t455, %t454
  br i1 %t457, label %bb131, label %bb133
bb131:
  %t458 = load i32, ptr %t12
  %t459 = add i32 %t458, 1
  store i32 %t459, ptr %t12
  br label %L72
L72:
  br label %do_inc89
do_inc89:
  %t460 = load i32, ptr %t8
  %t461 = add i32 %t460, 2
  store i32 %t461, ptr %t8
  %t456 = add i64 %t455, 1
  br label %do_test88
bb133:
  %t462 = load i32, ptr %t8
  store i32 %t462, ptr %t7
  store i32 106, ptr %t9
  br label %L40070
L40070:
  %t463 = load i32, ptr %t7
  %t464 = sub i32 %t463, 106
  %t465 = icmp slt i32 %t464, 0
  br i1 %t465, label %L20070, label %arith_if_zero90
arith_if_zero90:
  %t466 = icmp eq i32 %t464, 0
  br i1 %t466, label %L10070, label %L20070
L30070:
  %t467 = load i32, ptr %t4
  %t468 = add i32 %t467, 1
  store i32 %t468, ptr %t4
  br label %bb137
bb137:
  %t469 = load i32, ptr %t1
  %t470 = load i32, ptr %t6
  %t471 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t472 = alloca i32, i32 1
  %t473 = getelementptr i32, ptr %t472, i32 0
  store i32 %t470, ptr %t473
  %t474 = alloca ptr, i32 1
  %t475 = getelementptr ptr, ptr %t474, i32 0
  store ptr %t473, ptr %t475
  %t476 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t469, ptr %t471, ptr %t474, ptr %t476, i32 1, i32 0)
  br label %bb138
bb138:
  %t477 = load i32, ptr %t5
  %t478 = icmp slt i32 %t477, 0
  br i1 %t478, label %L10070, label %arith_if_zero91
arith_if_zero91:
  %t479 = icmp eq i32 %t477, 0
  br i1 %t479, label %L81, label %L20070
L10070:
  %t480 = load i32, ptr %t2
  %t481 = add i32 %t480, 1
  store i32 %t481, ptr %t2
  br label %bb140
bb140:
  %t482 = load i32, ptr %t1
  %t483 = load i32, ptr %t6
  %t484 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t485 = alloca i32, i32 1
  %t486 = getelementptr i32, ptr %t485, i32 0
  store i32 %t483, ptr %t486
  %t487 = alloca ptr, i32 1
  %t488 = getelementptr ptr, ptr %t487, i32 0
  store ptr %t486, ptr %t488
  %t489 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t482, ptr %t484, ptr %t487, ptr %t489, i32 1, i32 0)
  br label %bb141
bb141:
  br label %L81
L20070:
  %t490 = load i32, ptr %t3
  %t491 = add i32 %t490, 1
  store i32 %t491, ptr %t3
  br label %bb143
bb143:
  %t492 = load i32, ptr %t1
  %t493 = load i32, ptr %t6
  %t494 = load i32, ptr %t7
  %t495 = load i32, ptr %t9
  %t496 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t497 = alloca i32, i32 3
  %t498 = getelementptr i32, ptr %t497, i32 0
  store i32 %t493, ptr %t498
  %t499 = getelementptr i32, ptr %t497, i32 1
  store i32 %t494, ptr %t499
  %t500 = getelementptr i32, ptr %t497, i32 2
  store i32 %t495, ptr %t500
  %t501 = alloca ptr, i32 3
  %t502 = getelementptr ptr, ptr %t501, i32 0
  store ptr %t498, ptr %t502
  %t503 = getelementptr ptr, ptr %t501, i32 1
  store ptr %t499, ptr %t503
  %t504 = getelementptr ptr, ptr %t501, i32 2
  store ptr %t500, ptr %t504
  %t505 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t492, ptr %t496, ptr %t501, ptr %t505, i32 3, i32 0)
  br label %L81
L81:
  br label %bb145
bb145:
  store i32 8, ptr %t6
  %t506 = load i32, ptr %t5
  %t507 = icmp slt i32 %t506, 0
  br i1 %t507, label %L30080, label %arith_if_zero92
arith_if_zero92:
  %t508 = icmp eq i32 %t506, 0
  br i1 %t508, label %L80, label %L30080
L80:
  br label %bb148
bb148:
  store i32 0, ptr %t7
  %t509 = load i32, ptr %t12
  store i32 %t509, ptr %t7
  store i32 3, ptr %t9
  br label %L40080
L40080:
  %t510 = load i32, ptr %t7
  %t511 = sub i32 %t510, 3
  %t512 = icmp slt i32 %t511, 0
  br i1 %t512, label %L20080, label %arith_if_zero93
arith_if_zero93:
  %t513 = icmp eq i32 %t511, 0
  br i1 %t513, label %L10080, label %L20080
L30080:
  %t514 = load i32, ptr %t4
  %t515 = add i32 %t514, 1
  store i32 %t515, ptr %t4
  br label %bb153
bb153:
  %t516 = load i32, ptr %t1
  %t517 = load i32, ptr %t6
  %t518 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t519 = alloca i32, i32 1
  %t520 = getelementptr i32, ptr %t519, i32 0
  store i32 %t517, ptr %t520
  %t521 = alloca ptr, i32 1
  %t522 = getelementptr ptr, ptr %t521, i32 0
  store ptr %t520, ptr %t522
  %t523 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t516, ptr %t518, ptr %t521, ptr %t523, i32 1, i32 0)
  br label %bb154
bb154:
  %t524 = load i32, ptr %t5
  %t525 = icmp slt i32 %t524, 0
  br i1 %t525, label %L10080, label %arith_if_zero94
arith_if_zero94:
  %t526 = icmp eq i32 %t524, 0
  br i1 %t526, label %L91, label %L20080
L10080:
  %t527 = load i32, ptr %t2
  %t528 = add i32 %t527, 1
  store i32 %t528, ptr %t2
  br label %bb156
bb156:
  %t529 = load i32, ptr %t1
  %t530 = load i32, ptr %t6
  %t531 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t532 = alloca i32, i32 1
  %t533 = getelementptr i32, ptr %t532, i32 0
  store i32 %t530, ptr %t533
  %t534 = alloca ptr, i32 1
  %t535 = getelementptr ptr, ptr %t534, i32 0
  store ptr %t533, ptr %t535
  %t536 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t529, ptr %t531, ptr %t534, ptr %t536, i32 1, i32 0)
  br label %bb157
bb157:
  br label %L91
L20080:
  %t537 = load i32, ptr %t3
  %t538 = add i32 %t537, 1
  store i32 %t538, ptr %t3
  br label %bb159
bb159:
  %t539 = load i32, ptr %t1
  %t540 = load i32, ptr %t6
  %t541 = load i32, ptr %t7
  %t542 = load i32, ptr %t9
  %t543 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t544 = alloca i32, i32 3
  %t545 = getelementptr i32, ptr %t544, i32 0
  store i32 %t540, ptr %t545
  %t546 = getelementptr i32, ptr %t544, i32 1
  store i32 %t541, ptr %t546
  %t547 = getelementptr i32, ptr %t544, i32 2
  store i32 %t542, ptr %t547
  %t548 = alloca ptr, i32 3
  %t549 = getelementptr ptr, ptr %t548, i32 0
  store ptr %t545, ptr %t549
  %t550 = getelementptr ptr, ptr %t548, i32 1
  store ptr %t546, ptr %t550
  %t551 = getelementptr ptr, ptr %t548, i32 2
  store ptr %t547, ptr %t551
  %t552 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t539, ptr %t543, ptr %t548, ptr %t552, i32 3, i32 0)
  br label %L91
L91:
  br label %bb161
bb161:
  store i32 9, ptr %t6
  %t553 = load i32, ptr %t5
  %t554 = icmp slt i32 %t553, 0
  br i1 %t554, label %L30090, label %arith_if_zero95
arith_if_zero95:
  %t555 = icmp eq i32 %t553, 0
  br i1 %t555, label %L90, label %L30090
L90:
  br label %bb164
bb164:
  store i32 0, ptr %t7
  br label %do_prelude96
do_prelude96:
  store i32 1, ptr %t8
  %t556 = icmp sle i32 1, 7
  %t557 = icmp ne i32 1, 0
  br i1 %t557, label %do_trip_range99, label %do_trip_zero_step100
do_trip_zero_step100:
  %t558 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t558, i32 366, i32 7)
  %t559 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t559)
  call void @llvm.trap()
  unreachable
do_trip_range99:
  br i1 %t556, label %do_trip_calc97, label %do_trip_empty98
do_trip_calc97:
  %t560 = sub i32 7, 1
  %t561 = add i32 %t560, 1
  %t562 = sdiv i32 %t561, 1
  %t563 = sext i32 %t562 to i64
  br label %do_trip_done101
do_trip_empty98:
  br label %do_trip_done101
do_trip_done101:
  %t564 = phi i64 [ %t563, %do_trip_calc97 ], [ 0, %do_trip_empty98 ]
  br label %do_test102
do_test102:
  %t565 = phi i64 [ 0, %do_trip_done101 ], [ %t566, %do_inc103 ]
  %t567 = icmp slt i64 %t565, %t564
  br i1 %t567, label %bb166, label %L93
bb166:
  %t568 = load i32, ptr %t8
  %t569 = icmp sge i32 %t568, 3
  br i1 %t569, label %if_then104, label %L92
if_then104:
  br label %L93
L92:
  br label %do_inc103
do_inc103:
  %t570 = load i32, ptr %t8
  %t571 = add i32 %t570, 1
  store i32 %t571, ptr %t8
  %t566 = add i64 %t565, 1
  br label %do_test102
L93:
  %t572 = load i32, ptr %t8
  store i32 %t572, ptr %t7
  br label %bb169
bb169:
  store i32 3, ptr %t9
  br label %L40090
L40090:
  %t573 = load i32, ptr %t7
  %t574 = sub i32 %t573, 3
  %t575 = icmp slt i32 %t574, 0
  br i1 %t575, label %L20090, label %arith_if_zero105
arith_if_zero105:
  %t576 = icmp eq i32 %t574, 0
  br i1 %t576, label %L10090, label %L20090
L30090:
  %t577 = load i32, ptr %t4
  %t578 = add i32 %t577, 1
  store i32 %t578, ptr %t4
  br label %bb172
bb172:
  %t579 = load i32, ptr %t1
  %t580 = load i32, ptr %t6
  %t581 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t582 = alloca i32, i32 1
  %t583 = getelementptr i32, ptr %t582, i32 0
  store i32 %t580, ptr %t583
  %t584 = alloca ptr, i32 1
  %t585 = getelementptr ptr, ptr %t584, i32 0
  store ptr %t583, ptr %t585
  %t586 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t579, ptr %t581, ptr %t584, ptr %t586, i32 1, i32 0)
  br label %bb173
bb173:
  %t587 = load i32, ptr %t5
  %t588 = icmp slt i32 %t587, 0
  br i1 %t588, label %L10090, label %arith_if_zero106
arith_if_zero106:
  %t589 = icmp eq i32 %t587, 0
  br i1 %t589, label %L101, label %L20090
L10090:
  %t590 = load i32, ptr %t2
  %t591 = add i32 %t590, 1
  store i32 %t591, ptr %t2
  br label %bb175
bb175:
  %t592 = load i32, ptr %t1
  %t593 = load i32, ptr %t6
  %t594 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t595 = alloca i32, i32 1
  %t596 = getelementptr i32, ptr %t595, i32 0
  store i32 %t593, ptr %t596
  %t597 = alloca ptr, i32 1
  %t598 = getelementptr ptr, ptr %t597, i32 0
  store ptr %t596, ptr %t598
  %t599 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t592, ptr %t594, ptr %t597, ptr %t599, i32 1, i32 0)
  br label %bb176
bb176:
  br label %L101
L20090:
  %t600 = load i32, ptr %t3
  %t601 = add i32 %t600, 1
  store i32 %t601, ptr %t3
  br label %bb178
bb178:
  %t602 = load i32, ptr %t1
  %t603 = load i32, ptr %t6
  %t604 = load i32, ptr %t7
  %t605 = load i32, ptr %t9
  %t606 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t607 = alloca i32, i32 3
  %t608 = getelementptr i32, ptr %t607, i32 0
  store i32 %t603, ptr %t608
  %t609 = getelementptr i32, ptr %t607, i32 1
  store i32 %t604, ptr %t609
  %t610 = getelementptr i32, ptr %t607, i32 2
  store i32 %t605, ptr %t610
  %t611 = alloca ptr, i32 3
  %t612 = getelementptr ptr, ptr %t611, i32 0
  store ptr %t608, ptr %t612
  %t613 = getelementptr ptr, ptr %t611, i32 1
  store ptr %t609, ptr %t613
  %t614 = getelementptr ptr, ptr %t611, i32 2
  store ptr %t610, ptr %t614
  %t615 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t602, ptr %t606, ptr %t611, ptr %t615, i32 3, i32 0)
  br label %L101
L101:
  br label %bb180
bb180:
  store i32 10, ptr %t6
  %t616 = load i32, ptr %t5
  %t617 = icmp slt i32 %t616, 0
  br i1 %t617, label %L30100, label %arith_if_zero107
arith_if_zero107:
  %t618 = icmp eq i32 %t616, 0
  br i1 %t618, label %L100, label %L30100
L100:
  br label %bb183
bb183:
  store i32 0, ptr %t7
  br label %do_prelude108
do_prelude108:
  store i32 100, ptr %t8
  %t619 = icmp sle i32 100, 10
  %t620 = icmp ne i32 3, 0
  br i1 %t620, label %do_trip_range111, label %do_trip_zero_step112
do_trip_zero_step112:
  %t621 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t621, i32 394, i32 7)
  %t622 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t622)
  call void @llvm.trap()
  unreachable
do_trip_range111:
  br i1 %t619, label %do_trip_calc109, label %do_trip_empty110
do_trip_calc109:
  %t623 = sub i32 10, 100
  %t624 = add i32 %t623, 3
  %t625 = sdiv i32 %t624, 3
  %t626 = sext i32 %t625 to i64
  br label %do_trip_done113
do_trip_empty110:
  br label %do_trip_done113
do_trip_done113:
  %t627 = phi i64 [ %t626, %do_trip_calc109 ], [ 0, %do_trip_empty110 ]
  br label %do_test114
do_test114:
  %t628 = phi i64 [ 0, %do_trip_done113 ], [ %t629, %do_inc115 ]
  %t630 = icmp slt i64 %t628, %t627
  br i1 %t630, label %bb185, label %bb187
bb185:
  %t631 = load i32, ptr %t7
  %t632 = add i32 %t631, 1
  store i32 %t632, ptr %t7
  br label %L102
L102:
  br label %do_inc115
do_inc115:
  %t633 = load i32, ptr %t8
  %t634 = add i32 %t633, 3
  store i32 %t634, ptr %t8
  %t629 = add i64 %t628, 1
  br label %do_test114
bb187:
  store i32 0, ptr %t9
  br label %L40100
L40100:
  %t635 = load i32, ptr %t7
  %t636 = icmp slt i32 %t635, 0
  br i1 %t636, label %L20100, label %arith_if_zero116
arith_if_zero116:
  %t637 = icmp eq i32 %t635, 0
  br i1 %t637, label %L10100, label %L20100
L30100:
  %t638 = load i32, ptr %t4
  %t639 = add i32 %t638, 1
  store i32 %t639, ptr %t4
  br label %bb190
bb190:
  %t640 = load i32, ptr %t1
  %t641 = load i32, ptr %t6
  %t642 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t643 = alloca i32, i32 1
  %t644 = getelementptr i32, ptr %t643, i32 0
  store i32 %t641, ptr %t644
  %t645 = alloca ptr, i32 1
  %t646 = getelementptr ptr, ptr %t645, i32 0
  store ptr %t644, ptr %t646
  %t647 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t640, ptr %t642, ptr %t645, ptr %t647, i32 1, i32 0)
  br label %bb191
bb191:
  %t648 = load i32, ptr %t5
  %t649 = icmp slt i32 %t648, 0
  br i1 %t649, label %L10100, label %arith_if_zero117
arith_if_zero117:
  %t650 = icmp eq i32 %t648, 0
  br i1 %t650, label %L111, label %L20100
L10100:
  %t651 = load i32, ptr %t2
  %t652 = add i32 %t651, 1
  store i32 %t652, ptr %t2
  br label %bb193
bb193:
  %t653 = load i32, ptr %t1
  %t654 = load i32, ptr %t6
  %t655 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t656 = alloca i32, i32 1
  %t657 = getelementptr i32, ptr %t656, i32 0
  store i32 %t654, ptr %t657
  %t658 = alloca ptr, i32 1
  %t659 = getelementptr ptr, ptr %t658, i32 0
  store ptr %t657, ptr %t659
  %t660 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t653, ptr %t655, ptr %t658, ptr %t660, i32 1, i32 0)
  br label %bb194
bb194:
  br label %L111
L20100:
  %t661 = load i32, ptr %t3
  %t662 = add i32 %t661, 1
  store i32 %t662, ptr %t3
  br label %bb196
bb196:
  %t663 = load i32, ptr %t1
  %t664 = load i32, ptr %t6
  %t665 = load i32, ptr %t7
  %t666 = load i32, ptr %t9
  %t667 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t668 = alloca i32, i32 3
  %t669 = getelementptr i32, ptr %t668, i32 0
  store i32 %t664, ptr %t669
  %t670 = getelementptr i32, ptr %t668, i32 1
  store i32 %t665, ptr %t670
  %t671 = getelementptr i32, ptr %t668, i32 2
  store i32 %t666, ptr %t671
  %t672 = alloca ptr, i32 3
  %t673 = getelementptr ptr, ptr %t672, i32 0
  store ptr %t669, ptr %t673
  %t674 = getelementptr ptr, ptr %t672, i32 1
  store ptr %t670, ptr %t674
  %t675 = getelementptr ptr, ptr %t672, i32 2
  store ptr %t671, ptr %t675
  %t676 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t663, ptr %t667, ptr %t672, ptr %t676, i32 3, i32 0)
  br label %L111
L111:
  br label %bb198
bb198:
  store i32 11, ptr %t6
  %t677 = load i32, ptr %t5
  %t678 = icmp slt i32 %t677, 0
  br i1 %t678, label %L30110, label %arith_if_zero118
arith_if_zero118:
  %t679 = icmp eq i32 %t677, 0
  br i1 %t679, label %L110, label %L30110
L110:
  br label %bb201
bb201:
  store i32 0, ptr %t7
  %t680 = load i32, ptr %t8
  store i32 %t680, ptr %t7
  store i32 100, ptr %t9
  br label %L40110
L40110:
  %t681 = load i32, ptr %t7
  %t682 = sub i32 %t681, 100
  %t683 = icmp slt i32 %t682, 0
  br i1 %t683, label %L20110, label %arith_if_zero119
arith_if_zero119:
  %t684 = icmp eq i32 %t682, 0
  br i1 %t684, label %L10110, label %L20110
L30110:
  %t685 = load i32, ptr %t4
  %t686 = add i32 %t685, 1
  store i32 %t686, ptr %t4
  br label %bb206
bb206:
  %t687 = load i32, ptr %t1
  %t688 = load i32, ptr %t6
  %t689 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t690 = alloca i32, i32 1
  %t691 = getelementptr i32, ptr %t690, i32 0
  store i32 %t688, ptr %t691
  %t692 = alloca ptr, i32 1
  %t693 = getelementptr ptr, ptr %t692, i32 0
  store ptr %t691, ptr %t693
  %t694 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t687, ptr %t689, ptr %t692, ptr %t694, i32 1, i32 0)
  br label %bb207
bb207:
  %t695 = load i32, ptr %t5
  %t696 = icmp slt i32 %t695, 0
  br i1 %t696, label %L10110, label %arith_if_zero120
arith_if_zero120:
  %t697 = icmp eq i32 %t695, 0
  br i1 %t697, label %L121, label %L20110
L10110:
  %t698 = load i32, ptr %t2
  %t699 = add i32 %t698, 1
  store i32 %t699, ptr %t2
  br label %bb209
bb209:
  %t700 = load i32, ptr %t1
  %t701 = load i32, ptr %t6
  %t702 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t703 = alloca i32, i32 1
  %t704 = getelementptr i32, ptr %t703, i32 0
  store i32 %t701, ptr %t704
  %t705 = alloca ptr, i32 1
  %t706 = getelementptr ptr, ptr %t705, i32 0
  store ptr %t704, ptr %t706
  %t707 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t700, ptr %t702, ptr %t705, ptr %t707, i32 1, i32 0)
  br label %bb210
bb210:
  br label %L121
L20110:
  %t708 = load i32, ptr %t3
  %t709 = add i32 %t708, 1
  store i32 %t709, ptr %t3
  br label %bb212
bb212:
  %t710 = load i32, ptr %t1
  %t711 = load i32, ptr %t6
  %t712 = load i32, ptr %t7
  %t713 = load i32, ptr %t9
  %t714 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t715 = alloca i32, i32 3
  %t716 = getelementptr i32, ptr %t715, i32 0
  store i32 %t711, ptr %t716
  %t717 = getelementptr i32, ptr %t715, i32 1
  store i32 %t712, ptr %t717
  %t718 = getelementptr i32, ptr %t715, i32 2
  store i32 %t713, ptr %t718
  %t719 = alloca ptr, i32 3
  %t720 = getelementptr ptr, ptr %t719, i32 0
  store ptr %t716, ptr %t720
  %t721 = getelementptr ptr, ptr %t719, i32 1
  store ptr %t717, ptr %t721
  %t722 = getelementptr ptr, ptr %t719, i32 2
  store ptr %t718, ptr %t722
  %t723 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t710, ptr %t714, ptr %t719, ptr %t723, i32 3, i32 0)
  br label %L121
L121:
  br label %bb214
bb214:
  store i32 12, ptr %t6
  %t724 = load i32, ptr %t5
  %t725 = icmp slt i32 %t724, 0
  br i1 %t725, label %L30120, label %arith_if_zero121
arith_if_zero121:
  %t726 = icmp eq i32 %t724, 0
  br i1 %t726, label %L120, label %L30120
L120:
  br label %bb217
bb217:
  store i32 0, ptr %t7
  br label %do_prelude122
do_prelude122:
  store i32 10, ptr %t8
  %t727 = sub i32 0, 3
  %t728 = icmp sge i32 10, 100
  %t729 = sub i32 0, %t727
  %t730 = icmp ne i32 %t729, 0
  br i1 %t730, label %do_trip_range125, label %do_trip_zero_step126
do_trip_zero_step126:
  %t731 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t731, i32 454, i32 7)
  %t732 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t732)
  call void @llvm.trap()
  unreachable
do_trip_range125:
  br i1 %t728, label %do_trip_calc123, label %do_trip_empty124
do_trip_calc123:
  %t733 = sub i32 10, 100
  %t734 = add i32 %t733, %t729
  %t735 = sdiv i32 %t734, %t729
  %t736 = sext i32 %t735 to i64
  br label %do_trip_done127
do_trip_empty124:
  br label %do_trip_done127
do_trip_done127:
  %t737 = phi i64 [ %t736, %do_trip_calc123 ], [ 0, %do_trip_empty124 ]
  br label %do_test128
do_test128:
  %t738 = phi i64 [ 0, %do_trip_done127 ], [ %t739, %do_inc129 ]
  %t740 = icmp slt i64 %t738, %t737
  br i1 %t740, label %bb219, label %bb221
bb219:
  %t741 = load i32, ptr %t7
  %t742 = add i32 %t741, 1
  store i32 %t742, ptr %t7
  br label %L122
L122:
  br label %do_inc129
do_inc129:
  %t743 = load i32, ptr %t8
  %t744 = add i32 %t743, %t727
  store i32 %t744, ptr %t8
  %t739 = add i64 %t738, 1
  br label %do_test128
bb221:
  store i32 0, ptr %t9
  br label %L40120
L40120:
  %t745 = load i32, ptr %t7
  %t746 = icmp slt i32 %t745, 0
  br i1 %t746, label %L20120, label %arith_if_zero130
arith_if_zero130:
  %t747 = icmp eq i32 %t745, 0
  br i1 %t747, label %L10120, label %L20120
L30120:
  %t748 = load i32, ptr %t4
  %t749 = add i32 %t748, 1
  store i32 %t749, ptr %t4
  br label %bb224
bb224:
  %t750 = load i32, ptr %t1
  %t751 = load i32, ptr %t6
  %t752 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t753 = alloca i32, i32 1
  %t754 = getelementptr i32, ptr %t753, i32 0
  store i32 %t751, ptr %t754
  %t755 = alloca ptr, i32 1
  %t756 = getelementptr ptr, ptr %t755, i32 0
  store ptr %t754, ptr %t756
  %t757 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t750, ptr %t752, ptr %t755, ptr %t757, i32 1, i32 0)
  br label %bb225
bb225:
  %t758 = load i32, ptr %t5
  %t759 = icmp slt i32 %t758, 0
  br i1 %t759, label %L10120, label %arith_if_zero131
arith_if_zero131:
  %t760 = icmp eq i32 %t758, 0
  br i1 %t760, label %L131, label %L20120
L10120:
  %t761 = load i32, ptr %t2
  %t762 = add i32 %t761, 1
  store i32 %t762, ptr %t2
  br label %bb227
bb227:
  %t763 = load i32, ptr %t1
  %t764 = load i32, ptr %t6
  %t765 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t766 = alloca i32, i32 1
  %t767 = getelementptr i32, ptr %t766, i32 0
  store i32 %t764, ptr %t767
  %t768 = alloca ptr, i32 1
  %t769 = getelementptr ptr, ptr %t768, i32 0
  store ptr %t767, ptr %t769
  %t770 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t763, ptr %t765, ptr %t768, ptr %t770, i32 1, i32 0)
  br label %bb228
bb228:
  br label %L131
L20120:
  %t771 = load i32, ptr %t3
  %t772 = add i32 %t771, 1
  store i32 %t772, ptr %t3
  br label %bb230
bb230:
  %t773 = load i32, ptr %t1
  %t774 = load i32, ptr %t6
  %t775 = load i32, ptr %t7
  %t776 = load i32, ptr %t9
  %t777 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t778 = alloca i32, i32 3
  %t779 = getelementptr i32, ptr %t778, i32 0
  store i32 %t774, ptr %t779
  %t780 = getelementptr i32, ptr %t778, i32 1
  store i32 %t775, ptr %t780
  %t781 = getelementptr i32, ptr %t778, i32 2
  store i32 %t776, ptr %t781
  %t782 = alloca ptr, i32 3
  %t783 = getelementptr ptr, ptr %t782, i32 0
  store ptr %t779, ptr %t783
  %t784 = getelementptr ptr, ptr %t782, i32 1
  store ptr %t780, ptr %t784
  %t785 = getelementptr ptr, ptr %t782, i32 2
  store ptr %t781, ptr %t785
  %t786 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t773, ptr %t777, ptr %t782, ptr %t786, i32 3, i32 0)
  br label %L131
L131:
  br label %bb232
bb232:
  store i32 13, ptr %t6
  %t787 = load i32, ptr %t5
  %t788 = icmp slt i32 %t787, 0
  br i1 %t788, label %L30130, label %arith_if_zero132
arith_if_zero132:
  %t789 = icmp eq i32 %t787, 0
  br i1 %t789, label %L130, label %L30130
L130:
  br label %bb235
bb235:
  store i32 0, ptr %t7
  %t790 = load i32, ptr %t8
  store i32 %t790, ptr %t7
  store i32 10, ptr %t9
  br label %L40130
L40130:
  %t791 = load i32, ptr %t7
  %t792 = sub i32 %t791, 10
  %t793 = icmp slt i32 %t792, 0
  br i1 %t793, label %L20130, label %arith_if_zero133
arith_if_zero133:
  %t794 = icmp eq i32 %t792, 0
  br i1 %t794, label %L10130, label %L20130
L30130:
  %t795 = load i32, ptr %t4
  %t796 = add i32 %t795, 1
  store i32 %t796, ptr %t4
  br label %bb240
bb240:
  %t797 = load i32, ptr %t1
  %t798 = load i32, ptr %t6
  %t799 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t800 = alloca i32, i32 1
  %t801 = getelementptr i32, ptr %t800, i32 0
  store i32 %t798, ptr %t801
  %t802 = alloca ptr, i32 1
  %t803 = getelementptr ptr, ptr %t802, i32 0
  store ptr %t801, ptr %t803
  %t804 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t797, ptr %t799, ptr %t802, ptr %t804, i32 1, i32 0)
  br label %bb241
bb241:
  %t805 = load i32, ptr %t5
  %t806 = icmp slt i32 %t805, 0
  br i1 %t806, label %L10130, label %arith_if_zero134
arith_if_zero134:
  %t807 = icmp eq i32 %t805, 0
  br i1 %t807, label %L141, label %L20130
L10130:
  %t808 = load i32, ptr %t2
  %t809 = add i32 %t808, 1
  store i32 %t809, ptr %t2
  br label %bb243
bb243:
  %t810 = load i32, ptr %t1
  %t811 = load i32, ptr %t6
  %t812 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t813 = alloca i32, i32 1
  %t814 = getelementptr i32, ptr %t813, i32 0
  store i32 %t811, ptr %t814
  %t815 = alloca ptr, i32 1
  %t816 = getelementptr ptr, ptr %t815, i32 0
  store ptr %t814, ptr %t816
  %t817 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t810, ptr %t812, ptr %t815, ptr %t817, i32 1, i32 0)
  br label %bb244
bb244:
  br label %L141
L20130:
  %t818 = load i32, ptr %t3
  %t819 = add i32 %t818, 1
  store i32 %t819, ptr %t3
  br label %bb246
bb246:
  %t820 = load i32, ptr %t1
  %t821 = load i32, ptr %t6
  %t822 = load i32, ptr %t7
  %t823 = load i32, ptr %t9
  %t824 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t825 = alloca i32, i32 3
  %t826 = getelementptr i32, ptr %t825, i32 0
  store i32 %t821, ptr %t826
  %t827 = getelementptr i32, ptr %t825, i32 1
  store i32 %t822, ptr %t827
  %t828 = getelementptr i32, ptr %t825, i32 2
  store i32 %t823, ptr %t828
  %t829 = alloca ptr, i32 3
  %t830 = getelementptr ptr, ptr %t829, i32 0
  store ptr %t826, ptr %t830
  %t831 = getelementptr ptr, ptr %t829, i32 1
  store ptr %t827, ptr %t831
  %t832 = getelementptr ptr, ptr %t829, i32 2
  store ptr %t828, ptr %t832
  %t833 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t820, ptr %t824, ptr %t829, ptr %t833, i32 3, i32 0)
  br label %L141
L141:
  br label %bb248
bb248:
  store i32 14, ptr %t6
  %t834 = load i32, ptr %t5
  %t835 = icmp slt i32 %t834, 0
  br i1 %t835, label %L30140, label %arith_if_zero135
arith_if_zero135:
  %t836 = icmp eq i32 %t834, 0
  br i1 %t836, label %L140, label %L30140
L140:
  br label %bb251
bb251:
  store i32 1, ptr %t7
  br label %do_prelude136
do_prelude136:
  store i32 1, ptr %t8
  %t837 = icmp sle i32 1, 1
  %t838 = icmp ne i32 1, 0
  br i1 %t838, label %do_trip_range139, label %do_trip_zero_step140
do_trip_zero_step140:
  %t839 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t839, i32 505, i32 7)
  %t840 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t840)
  call void @llvm.trap()
  unreachable
do_trip_range139:
  br i1 %t837, label %do_trip_calc137, label %do_trip_empty138
do_trip_calc137:
  %t841 = sub i32 1, 1
  %t842 = add i32 %t841, 1
  %t843 = sdiv i32 %t842, 1
  %t844 = sext i32 %t843 to i64
  br label %do_trip_done141
do_trip_empty138:
  br label %do_trip_done141
do_trip_done141:
  %t845 = phi i64 [ %t844, %do_trip_calc137 ], [ 0, %do_trip_empty138 ]
  br label %do_test142
do_test142:
  %t846 = phi i64 [ 0, %do_trip_done141 ], [ %t847, %do_inc143 ]
  %t848 = icmp slt i64 %t846, %t845
  br i1 %t848, label %bb253, label %bb261
bb253:
  %t849 = load i32, ptr %t7
  %t850 = mul i32 %t849, 2
  store i32 %t850, ptr %t7
  br label %do_prelude144
do_prelude144:
  store i32 10, ptr %t12
  %t851 = icmp sle i32 10, 10
  %t852 = icmp ne i32 10, 0
  br i1 %t852, label %do_trip_range147, label %do_trip_zero_step148
do_trip_zero_step148:
  %t853 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t853, i32 507, i32 7)
  %t854 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t854)
  call void @llvm.trap()
  unreachable
do_trip_range147:
  br i1 %t851, label %do_trip_calc145, label %do_trip_empty146
do_trip_calc145:
  %t855 = sub i32 10, 10
  %t856 = add i32 %t855, 10
  %t857 = sdiv i32 %t856, 10
  %t858 = sext i32 %t857 to i64
  br label %do_trip_done149
do_trip_empty146:
  br label %do_trip_done149
do_trip_done149:
  %t859 = phi i64 [ %t858, %do_trip_calc145 ], [ 0, %do_trip_empty146 ]
  br label %do_test150
do_test150:
  %t860 = phi i64 [ 0, %do_trip_done149 ], [ %t861, %do_inc151 ]
  %t862 = icmp slt i64 %t860, %t859
  br i1 %t862, label %bb255, label %L144
bb255:
  %t863 = load i32, ptr %t7
  %t864 = mul i32 %t863, 3
  store i32 %t864, ptr %t7
  br label %do_prelude152
do_prelude152:
  store i32 100, ptr %t13
  %t865 = sub i32 0, 2
  %t866 = icmp sge i32 100, 100
  %t867 = sub i32 0, %t865
  %t868 = icmp ne i32 %t867, 0
  br i1 %t868, label %do_trip_range155, label %do_trip_zero_step156
do_trip_zero_step156:
  %t869 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t869, i32 509, i32 7)
  %t870 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t870)
  call void @llvm.trap()
  unreachable
do_trip_range155:
  br i1 %t866, label %do_trip_calc153, label %do_trip_empty154
do_trip_calc153:
  %t871 = sub i32 100, 100
  %t872 = add i32 %t871, %t867
  %t873 = sdiv i32 %t872, %t867
  %t874 = sext i32 %t873 to i64
  br label %do_trip_done157
do_trip_empty154:
  br label %do_trip_done157
do_trip_done157:
  %t875 = phi i64 [ %t874, %do_trip_calc153 ], [ 0, %do_trip_empty154 ]
  br label %do_test158
do_test158:
  %t876 = phi i64 [ 0, %do_trip_done157 ], [ %t877, %do_inc159 ]
  %t878 = icmp slt i64 %t876, %t875
  br i1 %t878, label %bb257, label %L143
bb257:
  %t879 = load i32, ptr %t7
  %t880 = mul i32 %t879, 5
  store i32 %t880, ptr %t7
  br label %L142
L142:
  br label %do_inc159
do_inc159:
  %t881 = load i32, ptr %t13
  %t882 = add i32 %t881, %t865
  store i32 %t882, ptr %t13
  %t877 = add i64 %t876, 1
  br label %do_test158
L143:
  br label %do_inc151
do_inc151:
  %t883 = load i32, ptr %t12
  %t884 = add i32 %t883, 10
  store i32 %t884, ptr %t12
  %t861 = add i64 %t860, 1
  br label %do_test150
L144:
  br label %do_inc143
do_inc143:
  %t885 = load i32, ptr %t8
  %t886 = add i32 %t885, 1
  store i32 %t886, ptr %t8
  %t847 = add i64 %t846, 1
  br label %do_test142
bb261:
  store i32 30, ptr %t9
  br label %L40140
L40140:
  %t887 = load i32, ptr %t7
  %t888 = sub i32 %t887, 30
  %t889 = icmp slt i32 %t888, 0
  br i1 %t889, label %L20140, label %arith_if_zero160
arith_if_zero160:
  %t890 = icmp eq i32 %t888, 0
  br i1 %t890, label %L10140, label %L20140
L30140:
  %t891 = load i32, ptr %t4
  %t892 = add i32 %t891, 1
  store i32 %t892, ptr %t4
  br label %bb264
bb264:
  %t893 = load i32, ptr %t1
  %t894 = load i32, ptr %t6
  %t895 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t896 = alloca i32, i32 1
  %t897 = getelementptr i32, ptr %t896, i32 0
  store i32 %t894, ptr %t897
  %t898 = alloca ptr, i32 1
  %t899 = getelementptr ptr, ptr %t898, i32 0
  store ptr %t897, ptr %t899
  %t900 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t893, ptr %t895, ptr %t898, ptr %t900, i32 1, i32 0)
  br label %bb265
bb265:
  %t901 = load i32, ptr %t5
  %t902 = icmp slt i32 %t901, 0
  br i1 %t902, label %L10140, label %arith_if_zero161
arith_if_zero161:
  %t903 = icmp eq i32 %t901, 0
  br i1 %t903, label %L151, label %L20140
L10140:
  %t904 = load i32, ptr %t2
  %t905 = add i32 %t904, 1
  store i32 %t905, ptr %t2
  br label %bb267
bb267:
  %t906 = load i32, ptr %t1
  %t907 = load i32, ptr %t6
  %t908 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t909 = alloca i32, i32 1
  %t910 = getelementptr i32, ptr %t909, i32 0
  store i32 %t907, ptr %t910
  %t911 = alloca ptr, i32 1
  %t912 = getelementptr ptr, ptr %t911, i32 0
  store ptr %t910, ptr %t912
  %t913 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t906, ptr %t908, ptr %t911, ptr %t913, i32 1, i32 0)
  br label %bb268
bb268:
  br label %L151
L20140:
  %t914 = load i32, ptr %t3
  %t915 = add i32 %t914, 1
  store i32 %t915, ptr %t3
  br label %bb270
bb270:
  %t916 = load i32, ptr %t1
  %t917 = load i32, ptr %t6
  %t918 = load i32, ptr %t7
  %t919 = load i32, ptr %t9
  %t920 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t921 = alloca i32, i32 3
  %t922 = getelementptr i32, ptr %t921, i32 0
  store i32 %t917, ptr %t922
  %t923 = getelementptr i32, ptr %t921, i32 1
  store i32 %t918, ptr %t923
  %t924 = getelementptr i32, ptr %t921, i32 2
  store i32 %t919, ptr %t924
  %t925 = alloca ptr, i32 3
  %t926 = getelementptr ptr, ptr %t925, i32 0
  store ptr %t922, ptr %t926
  %t927 = getelementptr ptr, ptr %t925, i32 1
  store ptr %t923, ptr %t927
  %t928 = getelementptr ptr, ptr %t925, i32 2
  store ptr %t924, ptr %t928
  %t929 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t916, ptr %t920, ptr %t925, ptr %t929, i32 3, i32 0)
  br label %L151
L151:
  br label %bb272
bb272:
  store i32 15, ptr %t6
  %t930 = load i32, ptr %t5
  %t931 = icmp slt i32 %t930, 0
  br i1 %t931, label %L30150, label %arith_if_zero162
arith_if_zero162:
  %t932 = icmp eq i32 %t930, 0
  br i1 %t932, label %L150, label %L30150
L150:
  br label %bb275
bb275:
  store i32 0, ptr %t7
  store i32 0, ptr %t8
  br label %do_prelude163
do_prelude163:
  store i32 1, ptr %t12
  %t933 = icmp sle i32 1, 10
  %t934 = icmp ne i32 1, 0
  br i1 %t934, label %do_trip_range166, label %do_trip_zero_step167
do_trip_zero_step167:
  %t935 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t935, i32 544, i32 7)
  %t936 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t936)
  call void @llvm.trap()
  unreachable
do_trip_range166:
  br i1 %t933, label %do_trip_calc164, label %do_trip_empty165
do_trip_calc164:
  %t937 = sub i32 10, 1
  %t938 = add i32 %t937, 1
  %t939 = sdiv i32 %t938, 1
  %t940 = sext i32 %t939 to i64
  br label %do_trip_done168
do_trip_empty165:
  br label %do_trip_done168
do_trip_done168:
  %t941 = phi i64 [ %t940, %do_trip_calc164 ], [ 0, %do_trip_empty165 ]
  br label %do_test169
do_test169:
  %t942 = phi i64 [ 0, %do_trip_done168 ], [ %t943, %do_inc170 ]
  %t944 = icmp slt i64 %t942, %t941
  br i1 %t944, label %bb278, label %L153
bb278:
  %t945 = load i32, ptr %t12
  store i32 %t945, ptr %t13
  br label %do_prelude171
do_prelude171:
  store i32 1, ptr %t14
  %t946 = icmp sle i32 1, 5
  %t947 = icmp ne i32 1, 0
  br i1 %t947, label %do_trip_range174, label %do_trip_zero_step175
do_trip_zero_step175:
  %t948 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t948, i32 546, i32 7)
  %t949 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t949)
  call void @llvm.trap()
  unreachable
do_trip_range174:
  br i1 %t946, label %do_trip_calc172, label %do_trip_empty173
do_trip_calc172:
  %t950 = sub i32 5, 1
  %t951 = add i32 %t950, 1
  %t952 = sdiv i32 %t951, 1
  %t953 = sext i32 %t952 to i64
  br label %do_trip_done176
do_trip_empty173:
  br label %do_trip_done176
do_trip_done176:
  %t954 = phi i64 [ %t953, %do_trip_calc172 ], [ 0, %do_trip_empty173 ]
  br label %do_test177
do_test177:
  %t955 = phi i64 [ 0, %do_trip_done176 ], [ %t956, %do_inc178 ]
  %t957 = icmp slt i64 %t955, %t954
  br i1 %t957, label %bb280, label %do_inc170
bb280:
  %t958 = load i32, ptr %t14
  store i32 %t958, ptr %t15
  br label %L152
L152:
  %t959 = load i32, ptr %t8
  %t960 = add i32 %t959, 1
  store i32 %t960, ptr %t8
  br label %do_inc178
do_inc178:
  %t961 = load i32, ptr %t14
  %t962 = add i32 %t961, 1
  store i32 %t962, ptr %t14
  %t956 = add i64 %t955, 1
  br label %do_test177
do_inc170:
  %t963 = load i32, ptr %t12
  %t964 = add i32 %t963, 1
  store i32 %t964, ptr %t12
  %t943 = add i64 %t942, 1
  br label %do_test169
L153:
  br label %bb283
bb283:
  %t965 = load i32, ptr %t12
  store i32 %t965, ptr %t7
  store i32 11, ptr %t9
  br label %L40150
L40150:
  %t966 = load i32, ptr %t7
  %t967 = sub i32 %t966, 11
  %t968 = icmp slt i32 %t967, 0
  br i1 %t968, label %L20150, label %arith_if_zero179
arith_if_zero179:
  %t969 = icmp eq i32 %t967, 0
  br i1 %t969, label %L10150, label %L20150
L30150:
  %t970 = load i32, ptr %t4
  %t971 = add i32 %t970, 1
  store i32 %t971, ptr %t4
  br label %bb287
bb287:
  %t972 = load i32, ptr %t1
  %t973 = load i32, ptr %t6
  %t974 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t975 = alloca i32, i32 1
  %t976 = getelementptr i32, ptr %t975, i32 0
  store i32 %t973, ptr %t976
  %t977 = alloca ptr, i32 1
  %t978 = getelementptr ptr, ptr %t977, i32 0
  store ptr %t976, ptr %t978
  %t979 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t972, ptr %t974, ptr %t977, ptr %t979, i32 1, i32 0)
  br label %bb288
bb288:
  %t980 = load i32, ptr %t5
  %t981 = icmp slt i32 %t980, 0
  br i1 %t981, label %L10150, label %arith_if_zero180
arith_if_zero180:
  %t982 = icmp eq i32 %t980, 0
  br i1 %t982, label %L161, label %L20150
L10150:
  %t983 = load i32, ptr %t2
  %t984 = add i32 %t983, 1
  store i32 %t984, ptr %t2
  br label %bb290
bb290:
  %t985 = load i32, ptr %t1
  %t986 = load i32, ptr %t6
  %t987 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t988 = alloca i32, i32 1
  %t989 = getelementptr i32, ptr %t988, i32 0
  store i32 %t986, ptr %t989
  %t990 = alloca ptr, i32 1
  %t991 = getelementptr ptr, ptr %t990, i32 0
  store ptr %t989, ptr %t991
  %t992 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t985, ptr %t987, ptr %t990, ptr %t992, i32 1, i32 0)
  br label %bb291
bb291:
  br label %L161
L20150:
  %t993 = load i32, ptr %t3
  %t994 = add i32 %t993, 1
  store i32 %t994, ptr %t3
  br label %bb293
bb293:
  %t995 = load i32, ptr %t1
  %t996 = load i32, ptr %t6
  %t997 = load i32, ptr %t7
  %t998 = load i32, ptr %t9
  %t999 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1000 = alloca i32, i32 3
  %t1001 = getelementptr i32, ptr %t1000, i32 0
  store i32 %t996, ptr %t1001
  %t1002 = getelementptr i32, ptr %t1000, i32 1
  store i32 %t997, ptr %t1002
  %t1003 = getelementptr i32, ptr %t1000, i32 2
  store i32 %t998, ptr %t1003
  %t1004 = alloca ptr, i32 3
  %t1005 = getelementptr ptr, ptr %t1004, i32 0
  store ptr %t1001, ptr %t1005
  %t1006 = getelementptr ptr, ptr %t1004, i32 1
  store ptr %t1002, ptr %t1006
  %t1007 = getelementptr ptr, ptr %t1004, i32 2
  store ptr %t1003, ptr %t1007
  %t1008 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t995, ptr %t999, ptr %t1004, ptr %t1008, i32 3, i32 0)
  br label %L161
L161:
  br label %bb295
bb295:
  store i32 16, ptr %t6
  %t1009 = load i32, ptr %t5
  %t1010 = icmp slt i32 %t1009, 0
  br i1 %t1010, label %L30160, label %arith_if_zero181
arith_if_zero181:
  %t1011 = icmp eq i32 %t1009, 0
  br i1 %t1011, label %L160, label %L30160
L160:
  br label %bb298
bb298:
  store i32 0, ptr %t7
  %t1012 = load i32, ptr %t13
  store i32 %t1012, ptr %t7
  store i32 10, ptr %t9
  br label %L40160
L40160:
  %t1013 = load i32, ptr %t7
  %t1014 = sub i32 %t1013, 10
  %t1015 = icmp slt i32 %t1014, 0
  br i1 %t1015, label %L20160, label %arith_if_zero182
arith_if_zero182:
  %t1016 = icmp eq i32 %t1014, 0
  br i1 %t1016, label %L10160, label %L20160
L30160:
  %t1017 = load i32, ptr %t4
  %t1018 = add i32 %t1017, 1
  store i32 %t1018, ptr %t4
  br label %bb303
bb303:
  %t1019 = load i32, ptr %t1
  %t1020 = load i32, ptr %t6
  %t1021 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1022 = alloca i32, i32 1
  %t1023 = getelementptr i32, ptr %t1022, i32 0
  store i32 %t1020, ptr %t1023
  %t1024 = alloca ptr, i32 1
  %t1025 = getelementptr ptr, ptr %t1024, i32 0
  store ptr %t1023, ptr %t1025
  %t1026 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1019, ptr %t1021, ptr %t1024, ptr %t1026, i32 1, i32 0)
  br label %bb304
bb304:
  %t1027 = load i32, ptr %t5
  %t1028 = icmp slt i32 %t1027, 0
  br i1 %t1028, label %L10160, label %arith_if_zero183
arith_if_zero183:
  %t1029 = icmp eq i32 %t1027, 0
  br i1 %t1029, label %L171, label %L20160
L10160:
  %t1030 = load i32, ptr %t2
  %t1031 = add i32 %t1030, 1
  store i32 %t1031, ptr %t2
  br label %bb306
bb306:
  %t1032 = load i32, ptr %t1
  %t1033 = load i32, ptr %t6
  %t1034 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1035 = alloca i32, i32 1
  %t1036 = getelementptr i32, ptr %t1035, i32 0
  store i32 %t1033, ptr %t1036
  %t1037 = alloca ptr, i32 1
  %t1038 = getelementptr ptr, ptr %t1037, i32 0
  store ptr %t1036, ptr %t1038
  %t1039 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1032, ptr %t1034, ptr %t1037, ptr %t1039, i32 1, i32 0)
  br label %bb307
bb307:
  br label %L171
L20160:
  %t1040 = load i32, ptr %t3
  %t1041 = add i32 %t1040, 1
  store i32 %t1041, ptr %t3
  br label %bb309
bb309:
  %t1042 = load i32, ptr %t1
  %t1043 = load i32, ptr %t6
  %t1044 = load i32, ptr %t7
  %t1045 = load i32, ptr %t9
  %t1046 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1047 = alloca i32, i32 3
  %t1048 = getelementptr i32, ptr %t1047, i32 0
  store i32 %t1043, ptr %t1048
  %t1049 = getelementptr i32, ptr %t1047, i32 1
  store i32 %t1044, ptr %t1049
  %t1050 = getelementptr i32, ptr %t1047, i32 2
  store i32 %t1045, ptr %t1050
  %t1051 = alloca ptr, i32 3
  %t1052 = getelementptr ptr, ptr %t1051, i32 0
  store ptr %t1048, ptr %t1052
  %t1053 = getelementptr ptr, ptr %t1051, i32 1
  store ptr %t1049, ptr %t1053
  %t1054 = getelementptr ptr, ptr %t1051, i32 2
  store ptr %t1050, ptr %t1054
  %t1055 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1042, ptr %t1046, ptr %t1051, ptr %t1055, i32 3, i32 0)
  br label %L171
L171:
  br label %bb311
bb311:
  store i32 17, ptr %t6
  %t1056 = load i32, ptr %t5
  %t1057 = icmp slt i32 %t1056, 0
  br i1 %t1057, label %L30170, label %arith_if_zero184
arith_if_zero184:
  %t1058 = icmp eq i32 %t1056, 0
  br i1 %t1058, label %L170, label %L30170
L170:
  br label %bb314
bb314:
  store i32 0, ptr %t7
  %t1059 = load i32, ptr %t14
  store i32 %t1059, ptr %t7
  store i32 6, ptr %t9
  br label %L40170
L40170:
  %t1060 = load i32, ptr %t7
  %t1061 = sub i32 %t1060, 6
  %t1062 = icmp slt i32 %t1061, 0
  br i1 %t1062, label %L20170, label %arith_if_zero185
arith_if_zero185:
  %t1063 = icmp eq i32 %t1061, 0
  br i1 %t1063, label %L10170, label %L20170
L30170:
  %t1064 = load i32, ptr %t4
  %t1065 = add i32 %t1064, 1
  store i32 %t1065, ptr %t4
  br label %bb319
bb319:
  %t1066 = load i32, ptr %t1
  %t1067 = load i32, ptr %t6
  %t1068 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1069 = alloca i32, i32 1
  %t1070 = getelementptr i32, ptr %t1069, i32 0
  store i32 %t1067, ptr %t1070
  %t1071 = alloca ptr, i32 1
  %t1072 = getelementptr ptr, ptr %t1071, i32 0
  store ptr %t1070, ptr %t1072
  %t1073 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1066, ptr %t1068, ptr %t1071, ptr %t1073, i32 1, i32 0)
  br label %bb320
bb320:
  %t1074 = load i32, ptr %t5
  %t1075 = icmp slt i32 %t1074, 0
  br i1 %t1075, label %L10170, label %arith_if_zero186
arith_if_zero186:
  %t1076 = icmp eq i32 %t1074, 0
  br i1 %t1076, label %L181, label %L20170
L10170:
  %t1077 = load i32, ptr %t2
  %t1078 = add i32 %t1077, 1
  store i32 %t1078, ptr %t2
  br label %bb322
bb322:
  %t1079 = load i32, ptr %t1
  %t1080 = load i32, ptr %t6
  %t1081 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1082 = alloca i32, i32 1
  %t1083 = getelementptr i32, ptr %t1082, i32 0
  store i32 %t1080, ptr %t1083
  %t1084 = alloca ptr, i32 1
  %t1085 = getelementptr ptr, ptr %t1084, i32 0
  store ptr %t1083, ptr %t1085
  %t1086 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1079, ptr %t1081, ptr %t1084, ptr %t1086, i32 1, i32 0)
  br label %bb323
bb323:
  br label %L181
L20170:
  %t1087 = load i32, ptr %t3
  %t1088 = add i32 %t1087, 1
  store i32 %t1088, ptr %t3
  br label %bb325
bb325:
  %t1089 = load i32, ptr %t1
  %t1090 = load i32, ptr %t6
  %t1091 = load i32, ptr %t7
  %t1092 = load i32, ptr %t9
  %t1093 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1094 = alloca i32, i32 3
  %t1095 = getelementptr i32, ptr %t1094, i32 0
  store i32 %t1090, ptr %t1095
  %t1096 = getelementptr i32, ptr %t1094, i32 1
  store i32 %t1091, ptr %t1096
  %t1097 = getelementptr i32, ptr %t1094, i32 2
  store i32 %t1092, ptr %t1097
  %t1098 = alloca ptr, i32 3
  %t1099 = getelementptr ptr, ptr %t1098, i32 0
  store ptr %t1095, ptr %t1099
  %t1100 = getelementptr ptr, ptr %t1098, i32 1
  store ptr %t1096, ptr %t1100
  %t1101 = getelementptr ptr, ptr %t1098, i32 2
  store ptr %t1097, ptr %t1101
  %t1102 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1089, ptr %t1093, ptr %t1098, ptr %t1102, i32 3, i32 0)
  br label %L181
L181:
  br label %bb327
bb327:
  store i32 18, ptr %t6
  %t1103 = load i32, ptr %t5
  %t1104 = icmp slt i32 %t1103, 0
  br i1 %t1104, label %L30180, label %arith_if_zero187
arith_if_zero187:
  %t1105 = icmp eq i32 %t1103, 0
  br i1 %t1105, label %L180, label %L30180
L180:
  br label %bb330
bb330:
  store i32 0, ptr %t7
  %t1106 = load i32, ptr %t15
  store i32 %t1106, ptr %t7
  store i32 5, ptr %t9
  br label %L40180
L40180:
  %t1107 = load i32, ptr %t7
  %t1108 = sub i32 %t1107, 5
  %t1109 = icmp slt i32 %t1108, 0
  br i1 %t1109, label %L20180, label %arith_if_zero188
arith_if_zero188:
  %t1110 = icmp eq i32 %t1108, 0
  br i1 %t1110, label %L10180, label %L20180
L30180:
  %t1111 = load i32, ptr %t4
  %t1112 = add i32 %t1111, 1
  store i32 %t1112, ptr %t4
  br label %bb335
bb335:
  %t1113 = load i32, ptr %t1
  %t1114 = load i32, ptr %t6
  %t1115 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1116 = alloca i32, i32 1
  %t1117 = getelementptr i32, ptr %t1116, i32 0
  store i32 %t1114, ptr %t1117
  %t1118 = alloca ptr, i32 1
  %t1119 = getelementptr ptr, ptr %t1118, i32 0
  store ptr %t1117, ptr %t1119
  %t1120 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1113, ptr %t1115, ptr %t1118, ptr %t1120, i32 1, i32 0)
  br label %bb336
bb336:
  %t1121 = load i32, ptr %t5
  %t1122 = icmp slt i32 %t1121, 0
  br i1 %t1122, label %L10180, label %arith_if_zero189
arith_if_zero189:
  %t1123 = icmp eq i32 %t1121, 0
  br i1 %t1123, label %L191, label %L20180
L10180:
  %t1124 = load i32, ptr %t2
  %t1125 = add i32 %t1124, 1
  store i32 %t1125, ptr %t2
  br label %bb338
bb338:
  %t1126 = load i32, ptr %t1
  %t1127 = load i32, ptr %t6
  %t1128 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1129 = alloca i32, i32 1
  %t1130 = getelementptr i32, ptr %t1129, i32 0
  store i32 %t1127, ptr %t1130
  %t1131 = alloca ptr, i32 1
  %t1132 = getelementptr ptr, ptr %t1131, i32 0
  store ptr %t1130, ptr %t1132
  %t1133 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1126, ptr %t1128, ptr %t1131, ptr %t1133, i32 1, i32 0)
  br label %bb339
bb339:
  br label %L191
L20180:
  %t1134 = load i32, ptr %t3
  %t1135 = add i32 %t1134, 1
  store i32 %t1135, ptr %t3
  br label %bb341
bb341:
  %t1136 = load i32, ptr %t1
  %t1137 = load i32, ptr %t6
  %t1138 = load i32, ptr %t7
  %t1139 = load i32, ptr %t9
  %t1140 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1141 = alloca i32, i32 3
  %t1142 = getelementptr i32, ptr %t1141, i32 0
  store i32 %t1137, ptr %t1142
  %t1143 = getelementptr i32, ptr %t1141, i32 1
  store i32 %t1138, ptr %t1143
  %t1144 = getelementptr i32, ptr %t1141, i32 2
  store i32 %t1139, ptr %t1144
  %t1145 = alloca ptr, i32 3
  %t1146 = getelementptr ptr, ptr %t1145, i32 0
  store ptr %t1142, ptr %t1146
  %t1147 = getelementptr ptr, ptr %t1145, i32 1
  store ptr %t1143, ptr %t1147
  %t1148 = getelementptr ptr, ptr %t1145, i32 2
  store ptr %t1144, ptr %t1148
  %t1149 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1136, ptr %t1140, ptr %t1145, ptr %t1149, i32 3, i32 0)
  br label %L191
L191:
  br label %bb343
bb343:
  store i32 19, ptr %t6
  %t1150 = load i32, ptr %t5
  %t1151 = icmp slt i32 %t1150, 0
  br i1 %t1151, label %L30190, label %arith_if_zero190
arith_if_zero190:
  %t1152 = icmp eq i32 %t1150, 0
  br i1 %t1152, label %L190, label %L30190
L190:
  br label %bb346
bb346:
  store i32 0, ptr %t7
  %t1153 = load i32, ptr %t8
  store i32 %t1153, ptr %t7
  store i32 50, ptr %t9
  br label %L40190
L40190:
  %t1154 = load i32, ptr %t7
  %t1155 = sub i32 %t1154, 50
  %t1156 = icmp slt i32 %t1155, 0
  br i1 %t1156, label %L20190, label %arith_if_zero191
arith_if_zero191:
  %t1157 = icmp eq i32 %t1155, 0
  br i1 %t1157, label %L10190, label %L20190
L30190:
  %t1158 = load i32, ptr %t4
  %t1159 = add i32 %t1158, 1
  store i32 %t1159, ptr %t4
  br label %bb351
bb351:
  %t1160 = load i32, ptr %t1
  %t1161 = load i32, ptr %t6
  %t1162 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1163 = alloca i32, i32 1
  %t1164 = getelementptr i32, ptr %t1163, i32 0
  store i32 %t1161, ptr %t1164
  %t1165 = alloca ptr, i32 1
  %t1166 = getelementptr ptr, ptr %t1165, i32 0
  store ptr %t1164, ptr %t1166
  %t1167 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1160, ptr %t1162, ptr %t1165, ptr %t1167, i32 1, i32 0)
  br label %bb352
bb352:
  %t1168 = load i32, ptr %t5
  %t1169 = icmp slt i32 %t1168, 0
  br i1 %t1169, label %L10190, label %arith_if_zero192
arith_if_zero192:
  %t1170 = icmp eq i32 %t1168, 0
  br i1 %t1170, label %L201, label %L20190
L10190:
  %t1171 = load i32, ptr %t2
  %t1172 = add i32 %t1171, 1
  store i32 %t1172, ptr %t2
  br label %bb354
bb354:
  %t1173 = load i32, ptr %t1
  %t1174 = load i32, ptr %t6
  %t1175 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1176 = alloca i32, i32 1
  %t1177 = getelementptr i32, ptr %t1176, i32 0
  store i32 %t1174, ptr %t1177
  %t1178 = alloca ptr, i32 1
  %t1179 = getelementptr ptr, ptr %t1178, i32 0
  store ptr %t1177, ptr %t1179
  %t1180 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1173, ptr %t1175, ptr %t1178, ptr %t1180, i32 1, i32 0)
  br label %bb355
bb355:
  br label %L201
L20190:
  %t1181 = load i32, ptr %t3
  %t1182 = add i32 %t1181, 1
  store i32 %t1182, ptr %t3
  br label %bb357
bb357:
  %t1183 = load i32, ptr %t1
  %t1184 = load i32, ptr %t6
  %t1185 = load i32, ptr %t7
  %t1186 = load i32, ptr %t9
  %t1187 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1188 = alloca i32, i32 3
  %t1189 = getelementptr i32, ptr %t1188, i32 0
  store i32 %t1184, ptr %t1189
  %t1190 = getelementptr i32, ptr %t1188, i32 1
  store i32 %t1185, ptr %t1190
  %t1191 = getelementptr i32, ptr %t1188, i32 2
  store i32 %t1186, ptr %t1191
  %t1192 = alloca ptr, i32 3
  %t1193 = getelementptr ptr, ptr %t1192, i32 0
  store ptr %t1189, ptr %t1193
  %t1194 = getelementptr ptr, ptr %t1192, i32 1
  store ptr %t1190, ptr %t1194
  %t1195 = getelementptr ptr, ptr %t1192, i32 2
  store ptr %t1191, ptr %t1195
  %t1196 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1183, ptr %t1187, ptr %t1192, ptr %t1196, i32 3, i32 0)
  br label %L201
L201:
  br label %bb359
bb359:
  store i32 20, ptr %t6
  %t1197 = load i32, ptr %t5
  %t1198 = icmp slt i32 %t1197, 0
  br i1 %t1198, label %L30200, label %arith_if_zero193
arith_if_zero193:
  %t1199 = icmp eq i32 %t1197, 0
  br i1 %t1199, label %L200, label %L30200
L200:
  br label %bb362
bb362:
  store i32 0, ptr %t7
  store i32 0, ptr %t16
  br label %do_prelude194
do_prelude194:
  store i32 1, ptr %t17
  %t1200 = icmp sle i32 1, 10
  %t1201 = icmp ne i32 1, 0
  br i1 %t1201, label %do_trip_range197, label %do_trip_zero_step198
do_trip_zero_step198:
  %t1202 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1202, i32 669, i32 7)
  %t1203 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1203)
  call void @llvm.trap()
  unreachable
do_trip_range197:
  br i1 %t1200, label %do_trip_calc195, label %do_trip_empty196
do_trip_calc195:
  %t1204 = sub i32 10, 1
  %t1205 = add i32 %t1204, 1
  %t1206 = sdiv i32 %t1205, 1
  %t1207 = sext i32 %t1206 to i64
  br label %do_trip_done199
do_trip_empty196:
  br label %do_trip_done199
do_trip_done199:
  %t1208 = phi i64 [ %t1207, %do_trip_calc195 ], [ 0, %do_trip_empty196 ]
  br label %do_test200
do_test200:
  %t1209 = phi i64 [ 0, %do_trip_done199 ], [ %t1210, %do_inc201 ]
  %t1211 = icmp slt i64 %t1209, %t1208
  br i1 %t1211, label %bb365, label %L203
bb365:
  %t1212 = load i32, ptr %t17
  store i32 %t1212, ptr %t18
  br label %do_prelude202
do_prelude202:
  store i32 5, ptr %t19
  %t1213 = icmp sle i32 5, 1
  %t1214 = icmp ne i32 1, 0
  br i1 %t1214, label %do_trip_range205, label %do_trip_zero_step206
do_trip_zero_step206:
  %t1215 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1215, i32 671, i32 7)
  %t1216 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1216)
  call void @llvm.trap()
  unreachable
do_trip_range205:
  br i1 %t1213, label %do_trip_calc203, label %do_trip_empty204
do_trip_calc203:
  %t1217 = sub i32 1, 5
  %t1218 = add i32 %t1217, 1
  %t1219 = sdiv i32 %t1218, 1
  %t1220 = sext i32 %t1219 to i64
  br label %do_trip_done207
do_trip_empty204:
  br label %do_trip_done207
do_trip_done207:
  %t1221 = phi i64 [ %t1220, %do_trip_calc203 ], [ 0, %do_trip_empty204 ]
  br label %do_test208
do_test208:
  %t1222 = phi i64 [ 0, %do_trip_done207 ], [ %t1223, %do_inc209 ]
  %t1224 = icmp slt i64 %t1222, %t1221
  br i1 %t1224, label %bb367, label %do_inc201
bb367:
  %t1225 = load i32, ptr %t19
  store i32 %t1225, ptr %t20
  br label %L202
L202:
  %t1226 = load i32, ptr %t16
  %t1227 = add i32 %t1226, 1
  store i32 %t1227, ptr %t16
  br label %do_inc209
do_inc209:
  %t1228 = load i32, ptr %t19
  %t1229 = add i32 %t1228, 1
  store i32 %t1229, ptr %t19
  %t1223 = add i64 %t1222, 1
  br label %do_test208
do_inc201:
  %t1230 = load i32, ptr %t17
  %t1231 = add i32 %t1230, 1
  store i32 %t1231, ptr %t17
  %t1210 = add i64 %t1209, 1
  br label %do_test200
L203:
  br label %bb370
bb370:
  %t1232 = load i32, ptr %t17
  store i32 %t1232, ptr %t7
  store i32 11, ptr %t9
  br label %L40200
L40200:
  %t1233 = load i32, ptr %t7
  %t1234 = sub i32 %t1233, 11
  %t1235 = icmp slt i32 %t1234, 0
  br i1 %t1235, label %L20200, label %arith_if_zero210
arith_if_zero210:
  %t1236 = icmp eq i32 %t1234, 0
  br i1 %t1236, label %L10200, label %L20200
L30200:
  %t1237 = load i32, ptr %t4
  %t1238 = add i32 %t1237, 1
  store i32 %t1238, ptr %t4
  br label %bb374
bb374:
  %t1239 = load i32, ptr %t1
  %t1240 = load i32, ptr %t6
  %t1241 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1242 = alloca i32, i32 1
  %t1243 = getelementptr i32, ptr %t1242, i32 0
  store i32 %t1240, ptr %t1243
  %t1244 = alloca ptr, i32 1
  %t1245 = getelementptr ptr, ptr %t1244, i32 0
  store ptr %t1243, ptr %t1245
  %t1246 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1239, ptr %t1241, ptr %t1244, ptr %t1246, i32 1, i32 0)
  br label %bb375
bb375:
  %t1247 = load i32, ptr %t5
  %t1248 = icmp slt i32 %t1247, 0
  br i1 %t1248, label %L10200, label %arith_if_zero211
arith_if_zero211:
  %t1249 = icmp eq i32 %t1247, 0
  br i1 %t1249, label %L211, label %L20200
L10200:
  %t1250 = load i32, ptr %t2
  %t1251 = add i32 %t1250, 1
  store i32 %t1251, ptr %t2
  br label %bb377
bb377:
  %t1252 = load i32, ptr %t1
  %t1253 = load i32, ptr %t6
  %t1254 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1255 = alloca i32, i32 1
  %t1256 = getelementptr i32, ptr %t1255, i32 0
  store i32 %t1253, ptr %t1256
  %t1257 = alloca ptr, i32 1
  %t1258 = getelementptr ptr, ptr %t1257, i32 0
  store ptr %t1256, ptr %t1258
  %t1259 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1252, ptr %t1254, ptr %t1257, ptr %t1259, i32 1, i32 0)
  br label %bb378
bb378:
  br label %L211
L20200:
  %t1260 = load i32, ptr %t3
  %t1261 = add i32 %t1260, 1
  store i32 %t1261, ptr %t3
  br label %bb380
bb380:
  %t1262 = load i32, ptr %t1
  %t1263 = load i32, ptr %t6
  %t1264 = load i32, ptr %t7
  %t1265 = load i32, ptr %t9
  %t1266 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1267 = alloca i32, i32 3
  %t1268 = getelementptr i32, ptr %t1267, i32 0
  store i32 %t1263, ptr %t1268
  %t1269 = getelementptr i32, ptr %t1267, i32 1
  store i32 %t1264, ptr %t1269
  %t1270 = getelementptr i32, ptr %t1267, i32 2
  store i32 %t1265, ptr %t1270
  %t1271 = alloca ptr, i32 3
  %t1272 = getelementptr ptr, ptr %t1271, i32 0
  store ptr %t1268, ptr %t1272
  %t1273 = getelementptr ptr, ptr %t1271, i32 1
  store ptr %t1269, ptr %t1273
  %t1274 = getelementptr ptr, ptr %t1271, i32 2
  store ptr %t1270, ptr %t1274
  %t1275 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1262, ptr %t1266, ptr %t1271, ptr %t1275, i32 3, i32 0)
  br label %L211
L211:
  br label %bb382
bb382:
  store i32 21, ptr %t6
  %t1276 = load i32, ptr %t5
  %t1277 = icmp slt i32 %t1276, 0
  br i1 %t1277, label %L30210, label %arith_if_zero212
arith_if_zero212:
  %t1278 = icmp eq i32 %t1276, 0
  br i1 %t1278, label %L210, label %L30210
L210:
  br label %bb385
bb385:
  store i32 0, ptr %t7
  %t1279 = load i32, ptr %t18
  store i32 %t1279, ptr %t7
  store i32 10, ptr %t9
  br label %L40210
L40210:
  %t1280 = load i32, ptr %t7
  %t1281 = sub i32 %t1280, 10
  %t1282 = icmp slt i32 %t1281, 0
  br i1 %t1282, label %L20210, label %arith_if_zero213
arith_if_zero213:
  %t1283 = icmp eq i32 %t1281, 0
  br i1 %t1283, label %L10210, label %L20210
L30210:
  %t1284 = load i32, ptr %t4
  %t1285 = add i32 %t1284, 1
  store i32 %t1285, ptr %t4
  br label %bb390
bb390:
  %t1286 = load i32, ptr %t1
  %t1287 = load i32, ptr %t6
  %t1288 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1289 = alloca i32, i32 1
  %t1290 = getelementptr i32, ptr %t1289, i32 0
  store i32 %t1287, ptr %t1290
  %t1291 = alloca ptr, i32 1
  %t1292 = getelementptr ptr, ptr %t1291, i32 0
  store ptr %t1290, ptr %t1292
  %t1293 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1286, ptr %t1288, ptr %t1291, ptr %t1293, i32 1, i32 0)
  br label %bb391
bb391:
  %t1294 = load i32, ptr %t5
  %t1295 = icmp slt i32 %t1294, 0
  br i1 %t1295, label %L10210, label %arith_if_zero214
arith_if_zero214:
  %t1296 = icmp eq i32 %t1294, 0
  br i1 %t1296, label %L221, label %L20210
L10210:
  %t1297 = load i32, ptr %t2
  %t1298 = add i32 %t1297, 1
  store i32 %t1298, ptr %t2
  br label %bb393
bb393:
  %t1299 = load i32, ptr %t1
  %t1300 = load i32, ptr %t6
  %t1301 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1302 = alloca i32, i32 1
  %t1303 = getelementptr i32, ptr %t1302, i32 0
  store i32 %t1300, ptr %t1303
  %t1304 = alloca ptr, i32 1
  %t1305 = getelementptr ptr, ptr %t1304, i32 0
  store ptr %t1303, ptr %t1305
  %t1306 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1299, ptr %t1301, ptr %t1304, ptr %t1306, i32 1, i32 0)
  br label %bb394
bb394:
  br label %L221
L20210:
  %t1307 = load i32, ptr %t3
  %t1308 = add i32 %t1307, 1
  store i32 %t1308, ptr %t3
  br label %bb396
bb396:
  %t1309 = load i32, ptr %t1
  %t1310 = load i32, ptr %t6
  %t1311 = load i32, ptr %t7
  %t1312 = load i32, ptr %t9
  %t1313 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1314 = alloca i32, i32 3
  %t1315 = getelementptr i32, ptr %t1314, i32 0
  store i32 %t1310, ptr %t1315
  %t1316 = getelementptr i32, ptr %t1314, i32 1
  store i32 %t1311, ptr %t1316
  %t1317 = getelementptr i32, ptr %t1314, i32 2
  store i32 %t1312, ptr %t1317
  %t1318 = alloca ptr, i32 3
  %t1319 = getelementptr ptr, ptr %t1318, i32 0
  store ptr %t1315, ptr %t1319
  %t1320 = getelementptr ptr, ptr %t1318, i32 1
  store ptr %t1316, ptr %t1320
  %t1321 = getelementptr ptr, ptr %t1318, i32 2
  store ptr %t1317, ptr %t1321
  %t1322 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1309, ptr %t1313, ptr %t1318, ptr %t1322, i32 3, i32 0)
  br label %L221
L221:
  br label %bb398
bb398:
  store i32 22, ptr %t6
  %t1323 = load i32, ptr %t5
  %t1324 = icmp slt i32 %t1323, 0
  br i1 %t1324, label %L30220, label %arith_if_zero215
arith_if_zero215:
  %t1325 = icmp eq i32 %t1323, 0
  br i1 %t1325, label %L220, label %L30220
L220:
  br label %bb401
bb401:
  store i32 0, ptr %t7
  %t1326 = load i32, ptr %t19
  store i32 %t1326, ptr %t7
  store i32 5, ptr %t9
  br label %L40220
L40220:
  %t1327 = load i32, ptr %t7
  %t1328 = sub i32 %t1327, 5
  %t1329 = icmp slt i32 %t1328, 0
  br i1 %t1329, label %L20220, label %arith_if_zero216
arith_if_zero216:
  %t1330 = icmp eq i32 %t1328, 0
  br i1 %t1330, label %L10220, label %L20220
L30220:
  %t1331 = load i32, ptr %t4
  %t1332 = add i32 %t1331, 1
  store i32 %t1332, ptr %t4
  br label %bb406
bb406:
  %t1333 = load i32, ptr %t1
  %t1334 = load i32, ptr %t6
  %t1335 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1336 = alloca i32, i32 1
  %t1337 = getelementptr i32, ptr %t1336, i32 0
  store i32 %t1334, ptr %t1337
  %t1338 = alloca ptr, i32 1
  %t1339 = getelementptr ptr, ptr %t1338, i32 0
  store ptr %t1337, ptr %t1339
  %t1340 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1333, ptr %t1335, ptr %t1338, ptr %t1340, i32 1, i32 0)
  br label %bb407
bb407:
  %t1341 = load i32, ptr %t5
  %t1342 = icmp slt i32 %t1341, 0
  br i1 %t1342, label %L10220, label %arith_if_zero217
arith_if_zero217:
  %t1343 = icmp eq i32 %t1341, 0
  br i1 %t1343, label %L231, label %L20220
L10220:
  %t1344 = load i32, ptr %t2
  %t1345 = add i32 %t1344, 1
  store i32 %t1345, ptr %t2
  br label %bb409
bb409:
  %t1346 = load i32, ptr %t1
  %t1347 = load i32, ptr %t6
  %t1348 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1349 = alloca i32, i32 1
  %t1350 = getelementptr i32, ptr %t1349, i32 0
  store i32 %t1347, ptr %t1350
  %t1351 = alloca ptr, i32 1
  %t1352 = getelementptr ptr, ptr %t1351, i32 0
  store ptr %t1350, ptr %t1352
  %t1353 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1346, ptr %t1348, ptr %t1351, ptr %t1353, i32 1, i32 0)
  br label %bb410
bb410:
  br label %L231
L20220:
  %t1354 = load i32, ptr %t3
  %t1355 = add i32 %t1354, 1
  store i32 %t1355, ptr %t3
  br label %bb412
bb412:
  %t1356 = load i32, ptr %t1
  %t1357 = load i32, ptr %t6
  %t1358 = load i32, ptr %t7
  %t1359 = load i32, ptr %t9
  %t1360 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1361 = alloca i32, i32 3
  %t1362 = getelementptr i32, ptr %t1361, i32 0
  store i32 %t1357, ptr %t1362
  %t1363 = getelementptr i32, ptr %t1361, i32 1
  store i32 %t1358, ptr %t1363
  %t1364 = getelementptr i32, ptr %t1361, i32 2
  store i32 %t1359, ptr %t1364
  %t1365 = alloca ptr, i32 3
  %t1366 = getelementptr ptr, ptr %t1365, i32 0
  store ptr %t1362, ptr %t1366
  %t1367 = getelementptr ptr, ptr %t1365, i32 1
  store ptr %t1363, ptr %t1367
  %t1368 = getelementptr ptr, ptr %t1365, i32 2
  store ptr %t1364, ptr %t1368
  %t1369 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1356, ptr %t1360, ptr %t1365, ptr %t1369, i32 3, i32 0)
  br label %L231
L231:
  br label %bb414
bb414:
  store i32 23, ptr %t6
  %t1370 = load i32, ptr %t5
  %t1371 = icmp slt i32 %t1370, 0
  br i1 %t1371, label %L30230, label %arith_if_zero218
arith_if_zero218:
  %t1372 = icmp eq i32 %t1370, 0
  br i1 %t1372, label %L230, label %L30230
L230:
  br label %bb417
bb417:
  store i32 0, ptr %t7
  %t1373 = load i32, ptr %t16
  store i32 %t1373, ptr %t7
  store i32 0, ptr %t9
  br label %L40230
L40230:
  %t1374 = load i32, ptr %t7
  %t1375 = sub i32 %t1374, 0
  %t1376 = icmp slt i32 %t1375, 0
  br i1 %t1376, label %L20230, label %arith_if_zero219
arith_if_zero219:
  %t1377 = icmp eq i32 %t1375, 0
  br i1 %t1377, label %L10230, label %L20230
L30230:
  %t1378 = load i32, ptr %t4
  %t1379 = add i32 %t1378, 1
  store i32 %t1379, ptr %t4
  br label %bb422
bb422:
  %t1380 = load i32, ptr %t1
  %t1381 = load i32, ptr %t6
  %t1382 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1383 = alloca i32, i32 1
  %t1384 = getelementptr i32, ptr %t1383, i32 0
  store i32 %t1381, ptr %t1384
  %t1385 = alloca ptr, i32 1
  %t1386 = getelementptr ptr, ptr %t1385, i32 0
  store ptr %t1384, ptr %t1386
  %t1387 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1380, ptr %t1382, ptr %t1385, ptr %t1387, i32 1, i32 0)
  br label %bb423
bb423:
  %t1388 = load i32, ptr %t5
  %t1389 = icmp slt i32 %t1388, 0
  br i1 %t1389, label %L10230, label %arith_if_zero220
arith_if_zero220:
  %t1390 = icmp eq i32 %t1388, 0
  br i1 %t1390, label %L241, label %L20230
L10230:
  %t1391 = load i32, ptr %t2
  %t1392 = add i32 %t1391, 1
  store i32 %t1392, ptr %t2
  br label %bb425
bb425:
  %t1393 = load i32, ptr %t1
  %t1394 = load i32, ptr %t6
  %t1395 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1396 = alloca i32, i32 1
  %t1397 = getelementptr i32, ptr %t1396, i32 0
  store i32 %t1394, ptr %t1397
  %t1398 = alloca ptr, i32 1
  %t1399 = getelementptr ptr, ptr %t1398, i32 0
  store ptr %t1397, ptr %t1399
  %t1400 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1393, ptr %t1395, ptr %t1398, ptr %t1400, i32 1, i32 0)
  br label %bb426
bb426:
  br label %L241
L20230:
  %t1401 = load i32, ptr %t3
  %t1402 = add i32 %t1401, 1
  store i32 %t1402, ptr %t3
  br label %bb428
bb428:
  %t1403 = load i32, ptr %t1
  %t1404 = load i32, ptr %t6
  %t1405 = load i32, ptr %t7
  %t1406 = load i32, ptr %t9
  %t1407 = getelementptr [46 x i8], ptr @str14, i32 0, i32 0
  %t1408 = alloca i32, i32 3
  %t1409 = getelementptr i32, ptr %t1408, i32 0
  store i32 %t1404, ptr %t1409
  %t1410 = getelementptr i32, ptr %t1408, i32 1
  store i32 %t1405, ptr %t1410
  %t1411 = getelementptr i32, ptr %t1408, i32 2
  store i32 %t1406, ptr %t1411
  %t1412 = alloca ptr, i32 3
  %t1413 = getelementptr ptr, ptr %t1412, i32 0
  store ptr %t1409, ptr %t1413
  %t1414 = getelementptr ptr, ptr %t1412, i32 1
  store ptr %t1410, ptr %t1414
  %t1415 = getelementptr ptr, ptr %t1412, i32 2
  store ptr %t1411, ptr %t1415
  %t1416 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1403, ptr %t1407, ptr %t1412, ptr %t1416, i32 3, i32 0)
  br label %L241
L241:
  br label %bb430
bb430:
  store i32 24, ptr %t6
  %t1417 = load i32, ptr %t5
  %t1418 = icmp slt i32 %t1417, 0
  br i1 %t1418, label %L30240, label %arith_if_zero221
arith_if_zero221:
  %t1419 = icmp eq i32 %t1417, 0
  br i1 %t1419, label %L240, label %L30240
L240:
  br label %bb433
bb433:
  store i32 0, ptr %t7
  br label %do_prelude222
do_prelude222:
  store i32 1, ptr %t8
  %t1420 = icmp sle i32 1, 10
  %t1421 = icmp ne i32 1, 0
  br i1 %t1421, label %do_trip_range225, label %do_trip_zero_step226
do_trip_zero_step226:
  %t1422 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1422, i32 767, i32 7)
  %t1423 = getelementptr [6 x i8], ptr @str10, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1423)
  call void @llvm.trap()
  unreachable
do_trip_range225:
  br i1 %t1420, label %do_trip_calc223, label %do_trip_empty224
do_trip_calc223:
  %t1424 = sub i32 10, 1
  %t1425 = add i32 %t1424, 1
  %t1426 = sdiv i32 %t1425, 1
  %t1427 = sext i32 %t1426 to i64
  br label %do_trip_done227
do_trip_empty224:
  br label %do_trip_done227
do_trip_done227:
  %t1428 = phi i64 [ %t1427, %do_trip_calc223 ], [ 0, %do_trip_empty224 ]
  br label %do_test228
do_test228:
  %t1429 = phi i64 [ 0, %do_trip_done227 ], [ %t1430, %do_inc229 ]
  %t1431 = icmp slt i64 %t1429, %t1428
  br i1 %t1431, label %bb435, label %bb437
bb435:
  %t1432 = load i32, ptr %t7
  %t1433 = add i32 %t1432, 1
  store i32 %t1433, ptr %t7
  br label %L242
L242:
  %t1434 = load i32, ptr %t8
  %t1435 = icmp sge i32 %t1434, 5
  br i1 %t1435, label %if_then230, label %do_inc229
if_then230:
  br label %L243
do_inc229:
  %t1436 = load i32, ptr %t8
  %t1437 = add i32 %t1436, 1
  store i32 %t1437, ptr %t8
  %t1430 = add i64 %t1429, 1
  br label %do_test228
bb437:
  store i32 0, ptr %t7
  br label %L243
L243:
  store i32 5, ptr %t9
  br label %L40240
L40240:
  %t1438 = load i32, ptr %t7
  %t1439 = sub i32 %t1438, 5
  %t1440 = icmp slt i32 %t1439, 0
  br i1 %t1440, label %L20240, label %arith_if_zero231
arith_if_zero231:
  %t1441 = icmp eq i32 %t1439, 0
  br i1 %t1441, label %L10240, label %L20240
L30240:
  %t1442 = load i32, ptr %t4
  %t1443 = add i32 %t1442, 1
  store i32 %t1443, ptr %t4
  br label %bb441
bb441:
  %t1444 = load i32, ptr %t1
  %t1445 = load i32, ptr %t6
  %t1446 = getelementptr [23 x i8], ptr @str11, i32 0, i32 0
  %t1447 = alloca i32, i32 1
  %t1448 = getelementptr i32, ptr %t1447, i32 0
  store i32 %t1445, ptr %t1448
  %t1449 = alloca ptr, i32 1
  %t1450 = getelementptr ptr, ptr %t1449, i32 0
  store ptr %t1448, ptr %t1450
  %t1451 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1444, ptr %t1446, ptr %t1449, ptr %t1451, i32 1, i32 0)
  br label %bb442
bb442:
  %t1452 = load i32, ptr %t5
  %t1453 = icmp slt i32 %t1452, 0
  br i1 %t1453, label %L10240, label %arith_if_zero232
arith_if_zero232:
  %t1454 = icmp eq i32 %t1452, 0
  br i1 %t1454, label %L251, label %L20240
L10240:
  %t1455 = load i32, ptr %t2
  %t1456 = add i32 %t1455, 1
  store i32 %t1456, ptr %t2
  br label %bb444
bb444:
  %t1457 = load i32, ptr %t1
  %t1458 = load i32, ptr %t6
  %t1459 = getelementptr [21 x i8], ptr @str13, i32 0, i32 0
  %t1460 = alloca i32, i32 1
  %t1461 = getelementptr i32, ptr %t1460, i32 0
  store i32 %t1458, ptr %t1461
  %t1462 = alloca ptr, i32 1
  %t1463 = getelementptr ptr, ptr %t1462, i32 0
  store ptr %t1461, ptr %t1463
  %t1464 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1457, ptr %t1459, ptr %t1462, ptr %t1464, i32 1, i32 0)
  br label %bb445
bb445:
  br label %L251
L20240:
  %t1465 = load i32, ptr %t3
  %t1466 = add i32 %t1465, 1
  store i32 %t1466, ptr %t3
  br label %bb447
bb447:
  %t1467 = load i32, ptr %t1
  %t1468 = load i32, ptr %t6
  %t1469 = load i32, ptr %t7
  %t1470 = load i32, ptr %t9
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
  br label %L251
L251:
  br label %bb449
bb449:
  %t1481 = load i32, ptr %t1
  %t1482 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1481, ptr %t1482, ptr null, ptr null, i32 0, i32 0)
  br label %bb450
bb450:
  %t1483 = load i32, ptr %t1
  %t1484 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1483, ptr %t1484, ptr null, ptr null, i32 0, i32 0)
  br label %bb451
bb451:
  %t1485 = load i32, ptr %t1
  %t1486 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1485, ptr %t1486, ptr null, ptr null, i32 0, i32 0)
  br label %bb452
bb452:
  %t1487 = load i32, ptr %t1
  %t1488 = getelementptr [43 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1487, ptr %t1488, ptr null, ptr null, i32 0, i32 0)
  br label %bb453
bb453:
  %t1489 = load i32, ptr %t1
  %t1490 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1489, ptr %t1490, ptr null, ptr null, i32 0, i32 0)
  br label %bb454
bb454:
  %t1491 = load i32, ptr %t1
  %t1492 = load i32, ptr %t3
  %t1493 = getelementptr [38 x i8], ptr @str17, i32 0, i32 0
  %t1494 = alloca i32, i32 1
  %t1495 = getelementptr i32, ptr %t1494, i32 0
  store i32 %t1492, ptr %t1495
  %t1496 = alloca ptr, i32 1
  %t1497 = getelementptr ptr, ptr %t1496, i32 0
  store ptr %t1495, ptr %t1497
  %t1498 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1491, ptr %t1493, ptr %t1496, ptr %t1498, i32 1, i32 0)
  br label %bb455
bb455:
  %t1499 = load i32, ptr %t1
  %t1500 = load i32, ptr %t2
  %t1501 = getelementptr [38 x i8], ptr @str18, i32 0, i32 0
  %t1502 = alloca i32, i32 1
  %t1503 = getelementptr i32, ptr %t1502, i32 0
  store i32 %t1500, ptr %t1503
  %t1504 = alloca ptr, i32 1
  %t1505 = getelementptr ptr, ptr %t1504, i32 0
  store ptr %t1503, ptr %t1505
  %t1506 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1499, ptr %t1501, ptr %t1504, ptr %t1506, i32 1, i32 0)
  br label %bb456
bb456:
  %t1507 = load i32, ptr %t1
  %t1508 = load i32, ptr %t4
  %t1509 = getelementptr [39 x i8], ptr @str19, i32 0, i32 0
  %t1510 = alloca i32, i32 1
  %t1511 = getelementptr i32, ptr %t1510, i32 0
  store i32 %t1508, ptr %t1511
  %t1512 = alloca ptr, i32 1
  %t1513 = getelementptr ptr, ptr %t1512, i32 0
  store ptr %t1511, ptr %t1513
  %t1514 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1507, ptr %t1509, ptr %t1512, ptr %t1514, i32 1, i32 0)
  br label %bb457
bb457:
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
@str6 = private unnamed_addr constant [32 x i8] c"                         FM256\0A\00", align 1
@str7 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@str8 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@str9 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM256.f\00", align 1
@str10 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str11 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str14 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str15 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str16 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM256\0A\00", align 1
@str17 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@str18 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@str19 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm256_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @llvm.trap()
declare void @col6forge_stop_report(i32, i32, ptr, i32)
