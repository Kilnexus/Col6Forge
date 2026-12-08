; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM025.f"
@__BLNK__ = common global [96 x i8] zeroinitializer, align 4
@fmt_fm025_90000 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm025_90002 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm025_90001 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm025_90003 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm025_90004 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm025_90005 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm025_90006 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm025_90011 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm025_90008 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@fmt_fm025_90009 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@fmt_fm025_90010 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
@fmt_fm025_80001 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm025_80002 = private unnamed_addr constant [21 x i8] c"     %5d       FAIL\0A\00", align 1
@fmt_fm025_80003 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@fmt_fm025_80004 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm025_80005 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm025_90007 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM025\0A\00", align 1
define void @fm025_() {
entry:
  %t0 = alloca i32, i32 8
  %t1 = alloca i32, i32 4
  %t2 = alloca i32, i32 2
  %t3 = alloca i32, i32 8
  %t4 = alloca i32, i32 8
  %t5 = alloca i32, i32 8
  %t6 = alloca float, i32 8
  %t7 = alloca float, i32 8
  %t8 = alloca float, i32 8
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
  %t22 = getelementptr i8, ptr @__BLNK__, i32 0
  %t23 = getelementptr i8, ptr @__BLNK__, i32 32
  %t24 = getelementptr i8, ptr @__BLNK__, i32 64
  br label %bb0
bb0:
  store i32 5, ptr %t9
  store i32 6, ptr %t10
  store i32 0, ptr %t11
  store i32 0, ptr %t12
  store i32 0, ptr %t13
  store i32 0, ptr %t14
  %t25 = load i32, ptr %t10
  %t26 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t25, ptr %t26, ptr null, ptr null, i32 0, i32 0)
  br label %bb7
bb7:
  %t27 = load i32, ptr %t10
  %t28 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t27, ptr %t28, ptr null, ptr null, i32 0, i32 0)
  br label %bb8
bb8:
  %t29 = load i32, ptr %t10
  %t30 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t29, ptr %t30, ptr null, ptr null, i32 0, i32 0)
  br label %bb9
bb9:
  %t31 = load i32, ptr %t10
  %t32 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t31, ptr %t32, ptr null, ptr null, i32 0, i32 0)
  br label %bb10
bb10:
  %t33 = load i32, ptr %t10
  %t34 = getelementptr [35 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t33, ptr %t34, ptr null, ptr null, i32 0, i32 0)
  br label %bb11
bb11:
  %t35 = load i32, ptr %t10
  %t36 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t35, ptr %t36, ptr null, ptr null, i32 0, i32 0)
  br label %bb12
bb12:
  %t37 = load i32, ptr %t10
  %t38 = getelementptr [51 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t37, ptr %t38, ptr null, ptr null, i32 0, i32 0)
  br label %bb13
bb13:
  %t39 = load i32, ptr %t10
  %t40 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t39, ptr %t40, ptr null, ptr null, i32 0, i32 0)
  br label %bb14
bb14:
  %t41 = load i32, ptr %t10
  %t42 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t41, ptr %t42, ptr null, ptr null, i32 0, i32 0)
  br label %bb15
bb15:
  %t43 = load i32, ptr %t10
  %t44 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t43, ptr %t44, ptr null, ptr null, i32 0, i32 0)
  br label %bb16
bb16:
  %t45 = load i32, ptr %t10
  %t46 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t45, ptr %t46, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t47 = load i32, ptr %t10
  %t48 = getelementptr [54 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t47, ptr %t48, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t49 = load i32, ptr %t10
  %t50 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t49, ptr %t50, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t51 = load i32, ptr %t10
  %t52 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t51, ptr %t52, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  store i32 653, ptr %t15
  %t53 = load i32, ptr %t14
  %t54 = icmp slt i32 %t53, 0
  br i1 %t54, label %L36530, label %arith_if_zero0
arith_if_zero0:
  %t55 = icmp eq i32 %t53, 0
  br i1 %t55, label %L6530, label %L36530
L6530:
  br label %bb23
bb23:
  br label %do_prelude1
do_prelude1:
  store i32 1, ptr %t16
  %t56 = icmp sle i32 1, 2
  %t57 = icmp ne i32 1, 0
  br i1 %t57, label %do_trip_range4, label %do_trip_zero_step5
do_trip_zero_step5:
  %t58 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t58, i32 115, i32 7)
  %t59 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t59)
  call void @llvm.trap()
  unreachable
do_trip_range4:
  br i1 %t56, label %do_trip_calc2, label %do_trip_empty3
do_trip_calc2:
  %t60 = sub i32 2, 1
  %t61 = add i32 %t60, 1
  %t62 = sdiv i32 %t61, 1
  %t63 = sext i32 %t62 to i64
  br label %do_trip_done6
do_trip_empty3:
  br label %do_trip_done6
do_trip_done6:
  %t64 = phi i64 [ %t63, %do_trip_calc2 ], [ 0, %do_trip_empty3 ]
  br label %do_test7
do_test7:
  %t65 = phi i64 [ 0, %do_trip_done6 ], [ %t66, %do_inc8 ]
  %t67 = icmp slt i64 %t65, %t64
  br i1 %t67, label %bb24, label %bb26
bb24:
  %t68 = load i32, ptr %t16
  %t69 = sext i32 %t68 to i64
  %t70 = sub i64 %t69, 1
  %t71 = mul i64 %t70, 1
  %t72 = add i64 0, %t71
  %t73 = getelementptr i32, ptr %t2, i64 %t72
  %t74 = load i32, ptr %t16
  store i32 %t74, ptr %t73
  br label %L6532
L6532:
  br label %do_inc8
do_inc8:
  %t75 = load i32, ptr %t16
  %t76 = add i32 %t75, 1
  store i32 %t76, ptr %t16
  %t66 = add i64 %t65, 1
  br label %do_test7
bb26:
  %t77 = sext i32 1 to i64
  %t78 = sub i64 %t77, 1
  %t79 = mul i64 %t78, 1
  %t80 = add i64 0, %t79
  %t81 = getelementptr i32, ptr %t2, i64 %t80
  %t82 = load i32, ptr %t81
  store i32 %t82, ptr %t17
  br label %L46530
L36530:
  %t83 = load i32, ptr %t13
  %t84 = add i32 %t83, 1
  store i32 %t84, ptr %t13
  br label %bb29
bb29:
  %t85 = load i32, ptr %t10
  %t86 = load i32, ptr %t15
  %t87 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t88 = alloca i32, i32 1
  %t89 = getelementptr i32, ptr %t88, i32 0
  store i32 %t86, ptr %t89
  %t90 = alloca ptr, i32 1
  %t91 = getelementptr ptr, ptr %t90, i32 0
  store ptr %t89, ptr %t91
  %t92 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t85, ptr %t87, ptr %t90, ptr %t92, i32 1, i32 0)
  br label %bb30
bb30:
  %t93 = load i32, ptr %t14
  %t94 = icmp slt i32 %t93, 0
  br i1 %t94, label %L46530, label %arith_if_zero9
arith_if_zero9:
  %t95 = icmp eq i32 %t93, 0
  br i1 %t95, label %L6541, label %L46530
L46530:
  %t96 = load i32, ptr %t17
  %t97 = sub i32 %t96, 1
  %t98 = icmp slt i32 %t97, 0
  br i1 %t98, label %L26530, label %arith_if_zero10
arith_if_zero10:
  %t99 = icmp eq i32 %t97, 0
  br i1 %t99, label %L16530, label %L26530
L16530:
  %t100 = load i32, ptr %t11
  %t101 = add i32 %t100, 1
  store i32 %t101, ptr %t11
  br label %bb33
bb33:
  %t102 = load i32, ptr %t10
  %t103 = load i32, ptr %t15
  %t104 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t105 = alloca i32, i32 1
  %t106 = getelementptr i32, ptr %t105, i32 0
  store i32 %t103, ptr %t106
  %t107 = alloca ptr, i32 1
  %t108 = getelementptr ptr, ptr %t107, i32 0
  store ptr %t106, ptr %t108
  %t109 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t102, ptr %t104, ptr %t107, ptr %t109, i32 1, i32 0)
  br label %bb34
bb34:
  br label %L6541
L26530:
  %t110 = load i32, ptr %t12
  %t111 = add i32 %t110, 1
  store i32 %t111, ptr %t12
  br label %bb36
bb36:
  store i32 1, ptr %t18
  %t112 = load i32, ptr %t10
  %t113 = load i32, ptr %t15
  %t114 = load i32, ptr %t17
  %t115 = load i32, ptr %t18
  %t116 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t117 = alloca i32, i32 3
  %t118 = getelementptr i32, ptr %t117, i32 0
  store i32 %t113, ptr %t118
  %t119 = getelementptr i32, ptr %t117, i32 1
  store i32 %t114, ptr %t119
  %t120 = getelementptr i32, ptr %t117, i32 2
  store i32 %t115, ptr %t120
  %t121 = alloca ptr, i32 3
  %t122 = getelementptr ptr, ptr %t121, i32 0
  store ptr %t118, ptr %t122
  %t123 = getelementptr ptr, ptr %t121, i32 1
  store ptr %t119, ptr %t123
  %t124 = getelementptr ptr, ptr %t121, i32 2
  store ptr %t120, ptr %t124
  %t125 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t112, ptr %t116, ptr %t121, ptr %t125, i32 3, i32 0)
  br label %L6541
L6541:
  br label %bb39
bb39:
  store i32 654, ptr %t15
  %t126 = load i32, ptr %t14
  %t127 = icmp slt i32 %t126, 0
  br i1 %t127, label %L36540, label %arith_if_zero11
arith_if_zero11:
  %t128 = icmp eq i32 %t126, 0
  br i1 %t128, label %L6540, label %L36540
L6540:
  br label %bb42
bb42:
  %t129 = sext i32 2 to i64
  %t130 = sub i64 %t129, 1
  %t131 = mul i64 %t130, 1
  %t132 = add i64 0, %t131
  %t133 = getelementptr i32, ptr %t2, i64 %t132
  %t134 = load i32, ptr %t133
  store i32 %t134, ptr %t17
  br label %L46540
L36540:
  %t135 = load i32, ptr %t13
  %t136 = add i32 %t135, 1
  store i32 %t136, ptr %t13
  br label %bb45
bb45:
  %t137 = load i32, ptr %t10
  %t138 = load i32, ptr %t15
  %t139 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t140 = alloca i32, i32 1
  %t141 = getelementptr i32, ptr %t140, i32 0
  store i32 %t138, ptr %t141
  %t142 = alloca ptr, i32 1
  %t143 = getelementptr ptr, ptr %t142, i32 0
  store ptr %t141, ptr %t143
  %t144 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t137, ptr %t139, ptr %t142, ptr %t144, i32 1, i32 0)
  br label %bb46
bb46:
  %t145 = load i32, ptr %t14
  %t146 = icmp slt i32 %t145, 0
  br i1 %t146, label %L46540, label %arith_if_zero12
arith_if_zero12:
  %t147 = icmp eq i32 %t145, 0
  br i1 %t147, label %L6551, label %L46540
L46540:
  %t148 = load i32, ptr %t17
  %t149 = sub i32 %t148, 2
  %t150 = icmp slt i32 %t149, 0
  br i1 %t150, label %L26540, label %arith_if_zero13
arith_if_zero13:
  %t151 = icmp eq i32 %t149, 0
  br i1 %t151, label %L16540, label %L26540
L16540:
  %t152 = load i32, ptr %t11
  %t153 = add i32 %t152, 1
  store i32 %t153, ptr %t11
  br label %bb49
bb49:
  %t154 = load i32, ptr %t10
  %t155 = load i32, ptr %t15
  %t156 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t157 = alloca i32, i32 1
  %t158 = getelementptr i32, ptr %t157, i32 0
  store i32 %t155, ptr %t158
  %t159 = alloca ptr, i32 1
  %t160 = getelementptr ptr, ptr %t159, i32 0
  store ptr %t158, ptr %t160
  %t161 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t154, ptr %t156, ptr %t159, ptr %t161, i32 1, i32 0)
  br label %bb50
bb50:
  br label %L6551
L26540:
  %t162 = load i32, ptr %t12
  %t163 = add i32 %t162, 1
  store i32 %t163, ptr %t12
  br label %bb52
bb52:
  store i32 2, ptr %t18
  %t164 = load i32, ptr %t10
  %t165 = load i32, ptr %t15
  %t166 = load i32, ptr %t17
  %t167 = load i32, ptr %t18
  %t168 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t169 = alloca i32, i32 3
  %t170 = getelementptr i32, ptr %t169, i32 0
  store i32 %t165, ptr %t170
  %t171 = getelementptr i32, ptr %t169, i32 1
  store i32 %t166, ptr %t171
  %t172 = getelementptr i32, ptr %t169, i32 2
  store i32 %t167, ptr %t172
  %t173 = alloca ptr, i32 3
  %t174 = getelementptr ptr, ptr %t173, i32 0
  store ptr %t170, ptr %t174
  %t175 = getelementptr ptr, ptr %t173, i32 1
  store ptr %t171, ptr %t175
  %t176 = getelementptr ptr, ptr %t173, i32 2
  store ptr %t172, ptr %t176
  %t177 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t164, ptr %t168, ptr %t173, ptr %t177, i32 3, i32 0)
  br label %L6551
L6551:
  br label %bb55
bb55:
  store i32 655, ptr %t15
  %t178 = load i32, ptr %t14
  %t179 = icmp slt i32 %t178, 0
  br i1 %t179, label %L36550, label %arith_if_zero14
arith_if_zero14:
  %t180 = icmp eq i32 %t178, 0
  br i1 %t180, label %L6550, label %L36550
L6550:
  br label %bb58
bb58:
  br label %do_prelude15
do_prelude15:
  store i32 1, ptr %t19
  %t181 = icmp sle i32 1, 2
  %t182 = icmp ne i32 1, 0
  br i1 %t182, label %do_trip_range18, label %do_trip_zero_step19
do_trip_zero_step19:
  %t183 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t183, i32 165, i32 7)
  %t184 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t184)
  call void @llvm.trap()
  unreachable
do_trip_range18:
  br i1 %t181, label %do_trip_calc16, label %do_trip_empty17
do_trip_calc16:
  %t185 = sub i32 2, 1
  %t186 = add i32 %t185, 1
  %t187 = sdiv i32 %t186, 1
  %t188 = sext i32 %t187 to i64
  br label %do_trip_done20
do_trip_empty17:
  br label %do_trip_done20
do_trip_done20:
  %t189 = phi i64 [ %t188, %do_trip_calc16 ], [ 0, %do_trip_empty17 ]
  br label %do_test21
do_test21:
  %t190 = phi i64 [ 0, %do_trip_done20 ], [ %t191, %do_inc22 ]
  %t192 = icmp slt i64 %t190, %t189
  br i1 %t192, label %bb59, label %bb62
bb59:
  %t193 = sext i32 1 to i64
  %t194 = sub i64 %t193, 1
  %t195 = mul i64 %t194, 1
  %t196 = add i64 0, %t195
  %t197 = load i32, ptr %t19
  %t198 = sext i32 %t197 to i64
  %t199 = sub i64 %t198, 1
  %t200 = sext i32 2 to i64
  %t201 = mul i64 1, %t200
  %t202 = mul i64 %t199, %t201
  %t203 = add i64 %t196, %t202
  %t204 = getelementptr i32, ptr %t1, i64 %t203
  %t205 = load i32, ptr %t19
  store i32 %t205, ptr %t204
  %t206 = sext i32 2 to i64
  %t207 = sub i64 %t206, 1
  %t208 = mul i64 %t207, 1
  %t209 = add i64 0, %t208
  %t210 = load i32, ptr %t19
  %t211 = sext i32 %t210 to i64
  %t212 = sub i64 %t211, 1
  %t213 = sext i32 2 to i64
  %t214 = mul i64 1, %t213
  %t215 = mul i64 %t212, %t214
  %t216 = add i64 %t209, %t215
  %t217 = getelementptr i32, ptr %t1, i64 %t216
  %t218 = load i32, ptr %t19
  store i32 %t218, ptr %t217
  br label %L6552
L6552:
  br label %do_inc22
do_inc22:
  %t219 = load i32, ptr %t19
  %t220 = add i32 %t219, 1
  store i32 %t220, ptr %t19
  %t191 = add i64 %t190, 1
  br label %do_test21
bb62:
  %t221 = sext i32 1 to i64
  %t222 = sub i64 %t221, 1
  %t223 = mul i64 %t222, 1
  %t224 = add i64 0, %t223
  %t225 = sext i32 1 to i64
  %t226 = sub i64 %t225, 1
  %t227 = sext i32 2 to i64
  %t228 = mul i64 1, %t227
  %t229 = mul i64 %t226, %t228
  %t230 = add i64 %t224, %t229
  %t231 = getelementptr i32, ptr %t1, i64 %t230
  %t232 = load i32, ptr %t231
  store i32 %t232, ptr %t17
  br label %L46550
L36550:
  %t233 = load i32, ptr %t13
  %t234 = add i32 %t233, 1
  store i32 %t234, ptr %t13
  br label %bb65
bb65:
  %t235 = load i32, ptr %t10
  %t236 = load i32, ptr %t15
  %t237 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t238 = alloca i32, i32 1
  %t239 = getelementptr i32, ptr %t238, i32 0
  store i32 %t236, ptr %t239
  %t240 = alloca ptr, i32 1
  %t241 = getelementptr ptr, ptr %t240, i32 0
  store ptr %t239, ptr %t241
  %t242 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t235, ptr %t237, ptr %t240, ptr %t242, i32 1, i32 0)
  br label %bb66
bb66:
  %t243 = load i32, ptr %t14
  %t244 = icmp slt i32 %t243, 0
  br i1 %t244, label %L46550, label %arith_if_zero23
arith_if_zero23:
  %t245 = icmp eq i32 %t243, 0
  br i1 %t245, label %L6561, label %L46550
L46550:
  %t246 = load i32, ptr %t17
  %t247 = sub i32 %t246, 1
  %t248 = icmp slt i32 %t247, 0
  br i1 %t248, label %L26550, label %arith_if_zero24
arith_if_zero24:
  %t249 = icmp eq i32 %t247, 0
  br i1 %t249, label %L16550, label %L26550
L16550:
  %t250 = load i32, ptr %t11
  %t251 = add i32 %t250, 1
  store i32 %t251, ptr %t11
  br label %bb69
bb69:
  %t252 = load i32, ptr %t10
  %t253 = load i32, ptr %t15
  %t254 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t255 = alloca i32, i32 1
  %t256 = getelementptr i32, ptr %t255, i32 0
  store i32 %t253, ptr %t256
  %t257 = alloca ptr, i32 1
  %t258 = getelementptr ptr, ptr %t257, i32 0
  store ptr %t256, ptr %t258
  %t259 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t252, ptr %t254, ptr %t257, ptr %t259, i32 1, i32 0)
  br label %bb70
bb70:
  br label %L6561
L26550:
  %t260 = load i32, ptr %t12
  %t261 = add i32 %t260, 1
  store i32 %t261, ptr %t12
  br label %bb72
bb72:
  store i32 1, ptr %t18
  %t262 = load i32, ptr %t10
  %t263 = load i32, ptr %t15
  %t264 = load i32, ptr %t17
  %t265 = load i32, ptr %t18
  %t266 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t267 = alloca i32, i32 3
  %t268 = getelementptr i32, ptr %t267, i32 0
  store i32 %t263, ptr %t268
  %t269 = getelementptr i32, ptr %t267, i32 1
  store i32 %t264, ptr %t269
  %t270 = getelementptr i32, ptr %t267, i32 2
  store i32 %t265, ptr %t270
  %t271 = alloca ptr, i32 3
  %t272 = getelementptr ptr, ptr %t271, i32 0
  store ptr %t268, ptr %t272
  %t273 = getelementptr ptr, ptr %t271, i32 1
  store ptr %t269, ptr %t273
  %t274 = getelementptr ptr, ptr %t271, i32 2
  store ptr %t270, ptr %t274
  %t275 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t262, ptr %t266, ptr %t271, ptr %t275, i32 3, i32 0)
  br label %L6561
L6561:
  br label %bb75
bb75:
  store i32 656, ptr %t15
  %t276 = load i32, ptr %t14
  %t277 = icmp slt i32 %t276, 0
  br i1 %t277, label %L36560, label %arith_if_zero25
arith_if_zero25:
  %t278 = icmp eq i32 %t276, 0
  br i1 %t278, label %L6560, label %L36560
L6560:
  br label %bb78
bb78:
  %t279 = sext i32 2 to i64
  %t280 = sub i64 %t279, 1
  %t281 = mul i64 %t280, 1
  %t282 = add i64 0, %t281
  %t283 = sext i32 2 to i64
  %t284 = sub i64 %t283, 1
  %t285 = sext i32 2 to i64
  %t286 = mul i64 1, %t285
  %t287 = mul i64 %t284, %t286
  %t288 = add i64 %t282, %t287
  %t289 = getelementptr i32, ptr %t1, i64 %t288
  %t290 = load i32, ptr %t289
  store i32 %t290, ptr %t17
  br label %L46560
L36560:
  %t291 = load i32, ptr %t13
  %t292 = add i32 %t291, 1
  store i32 %t292, ptr %t13
  br label %bb81
bb81:
  %t293 = load i32, ptr %t10
  %t294 = load i32, ptr %t15
  %t295 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t296 = alloca i32, i32 1
  %t297 = getelementptr i32, ptr %t296, i32 0
  store i32 %t294, ptr %t297
  %t298 = alloca ptr, i32 1
  %t299 = getelementptr ptr, ptr %t298, i32 0
  store ptr %t297, ptr %t299
  %t300 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t293, ptr %t295, ptr %t298, ptr %t300, i32 1, i32 0)
  br label %bb82
bb82:
  %t301 = load i32, ptr %t14
  %t302 = icmp slt i32 %t301, 0
  br i1 %t302, label %L46560, label %arith_if_zero26
arith_if_zero26:
  %t303 = icmp eq i32 %t301, 0
  br i1 %t303, label %L6571, label %L46560
L46560:
  %t304 = load i32, ptr %t17
  %t305 = sub i32 %t304, 2
  %t306 = icmp slt i32 %t305, 0
  br i1 %t306, label %L26560, label %arith_if_zero27
arith_if_zero27:
  %t307 = icmp eq i32 %t305, 0
  br i1 %t307, label %L16560, label %L26560
L16560:
  %t308 = load i32, ptr %t11
  %t309 = add i32 %t308, 1
  store i32 %t309, ptr %t11
  br label %bb85
bb85:
  %t310 = load i32, ptr %t10
  %t311 = load i32, ptr %t15
  %t312 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t313 = alloca i32, i32 1
  %t314 = getelementptr i32, ptr %t313, i32 0
  store i32 %t311, ptr %t314
  %t315 = alloca ptr, i32 1
  %t316 = getelementptr ptr, ptr %t315, i32 0
  store ptr %t314, ptr %t316
  %t317 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t310, ptr %t312, ptr %t315, ptr %t317, i32 1, i32 0)
  br label %bb86
bb86:
  br label %L6571
L26560:
  %t318 = load i32, ptr %t12
  %t319 = add i32 %t318, 1
  store i32 %t319, ptr %t12
  br label %bb88
bb88:
  store i32 2, ptr %t18
  %t320 = load i32, ptr %t10
  %t321 = load i32, ptr %t15
  %t322 = load i32, ptr %t17
  %t323 = load i32, ptr %t18
  %t324 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t325 = alloca i32, i32 3
  %t326 = getelementptr i32, ptr %t325, i32 0
  store i32 %t321, ptr %t326
  %t327 = getelementptr i32, ptr %t325, i32 1
  store i32 %t322, ptr %t327
  %t328 = getelementptr i32, ptr %t325, i32 2
  store i32 %t323, ptr %t328
  %t329 = alloca ptr, i32 3
  %t330 = getelementptr ptr, ptr %t329, i32 0
  store ptr %t326, ptr %t330
  %t331 = getelementptr ptr, ptr %t329, i32 1
  store ptr %t327, ptr %t331
  %t332 = getelementptr ptr, ptr %t329, i32 2
  store ptr %t328, ptr %t332
  %t333 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t320, ptr %t324, ptr %t329, ptr %t333, i32 3, i32 0)
  br label %L6571
L6571:
  br label %bb91
bb91:
  store i32 657, ptr %t15
  %t334 = load i32, ptr %t14
  %t335 = icmp slt i32 %t334, 0
  br i1 %t335, label %L36570, label %arith_if_zero28
arith_if_zero28:
  %t336 = icmp eq i32 %t334, 0
  br i1 %t336, label %L6570, label %L36570
L6570:
  br label %bb94
bb94:
  store i32 0, ptr %t20
  br label %do_prelude29
do_prelude29:
  store i32 1, ptr %t16
  %t337 = icmp sle i32 1, 2
  %t338 = icmp ne i32 1, 0
  br i1 %t338, label %do_trip_range32, label %do_trip_zero_step33
do_trip_zero_step33:
  %t339 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t339, i32 215, i32 7)
  %t340 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t340)
  call void @llvm.trap()
  unreachable
do_trip_range32:
  br i1 %t337, label %do_trip_calc30, label %do_trip_empty31
do_trip_calc30:
  %t341 = sub i32 2, 1
  %t342 = add i32 %t341, 1
  %t343 = sdiv i32 %t342, 1
  %t344 = sext i32 %t343 to i64
  br label %do_trip_done34
do_trip_empty31:
  br label %do_trip_done34
do_trip_done34:
  %t345 = phi i64 [ %t344, %do_trip_calc30 ], [ 0, %do_trip_empty31 ]
  br label %do_test35
do_test35:
  %t346 = phi i64 [ 0, %do_trip_done34 ], [ %t347, %do_inc36 ]
  %t348 = icmp slt i64 %t346, %t345
  br i1 %t348, label %bb96, label %bb101
bb96:
  br label %do_prelude37
do_prelude37:
  store i32 1, ptr %t19
  %t349 = icmp sle i32 1, 2
  %t350 = icmp ne i32 1, 0
  br i1 %t350, label %do_trip_range40, label %do_trip_zero_step41
do_trip_zero_step41:
  %t351 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t351, i32 216, i32 7)
  %t352 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t352)
  call void @llvm.trap()
  unreachable
do_trip_range40:
  br i1 %t349, label %do_trip_calc38, label %do_trip_empty39
do_trip_calc38:
  %t353 = sub i32 2, 1
  %t354 = add i32 %t353, 1
  %t355 = sdiv i32 %t354, 1
  %t356 = sext i32 %t355 to i64
  br label %do_trip_done42
do_trip_empty39:
  br label %do_trip_done42
do_trip_done42:
  %t357 = phi i64 [ %t356, %do_trip_calc38 ], [ 0, %do_trip_empty39 ]
  br label %do_test43
do_test43:
  %t358 = phi i64 [ 0, %do_trip_done42 ], [ %t359, %do_inc44 ]
  %t360 = icmp slt i64 %t358, %t357
  br i1 %t360, label %bb97, label %L6573
bb97:
  %t361 = load i32, ptr %t20
  %t362 = add i32 %t361, 1
  store i32 %t362, ptr %t20
  %t363 = load i32, ptr %t16
  %t364 = sext i32 %t363 to i64
  %t365 = sub i64 %t364, 1
  %t366 = mul i64 %t365, 1
  %t367 = add i64 0, %t366
  %t368 = load i32, ptr %t19
  %t369 = sext i32 %t368 to i64
  %t370 = sub i64 %t369, 1
  %t371 = sext i32 2 to i64
  %t372 = mul i64 1, %t371
  %t373 = mul i64 %t370, %t372
  %t374 = add i64 %t367, %t373
  %t375 = getelementptr i32, ptr %t1, i64 %t374
  %t376 = load i32, ptr %t20
  store i32 %t376, ptr %t375
  br label %L6572
L6572:
  br label %do_inc44
do_inc44:
  %t377 = load i32, ptr %t19
  %t378 = add i32 %t377, 1
  store i32 %t378, ptr %t19
  %t359 = add i64 %t358, 1
  br label %do_test43
L6573:
  br label %do_inc36
do_inc36:
  %t379 = load i32, ptr %t16
  %t380 = add i32 %t379, 1
  store i32 %t380, ptr %t16
  %t347 = add i64 %t346, 1
  br label %do_test35
bb101:
  %t381 = sext i32 1 to i64
  %t382 = sub i64 %t381, 1
  %t383 = mul i64 %t382, 1
  %t384 = add i64 0, %t383
  %t385 = sext i32 2 to i64
  %t386 = sub i64 %t385, 1
  %t387 = sext i32 2 to i64
  %t388 = mul i64 1, %t387
  %t389 = mul i64 %t386, %t388
  %t390 = add i64 %t384, %t389
  %t391 = getelementptr i32, ptr %t1, i64 %t390
  %t392 = load i32, ptr %t391
  store i32 %t392, ptr %t17
  br label %L46570
L36570:
  %t393 = load i32, ptr %t13
  %t394 = add i32 %t393, 1
  store i32 %t394, ptr %t13
  br label %bb104
bb104:
  %t395 = load i32, ptr %t10
  %t396 = load i32, ptr %t15
  %t397 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t398 = alloca i32, i32 1
  %t399 = getelementptr i32, ptr %t398, i32 0
  store i32 %t396, ptr %t399
  %t400 = alloca ptr, i32 1
  %t401 = getelementptr ptr, ptr %t400, i32 0
  store ptr %t399, ptr %t401
  %t402 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t395, ptr %t397, ptr %t400, ptr %t402, i32 1, i32 0)
  br label %bb105
bb105:
  %t403 = load i32, ptr %t14
  %t404 = icmp slt i32 %t403, 0
  br i1 %t404, label %L46570, label %arith_if_zero45
arith_if_zero45:
  %t405 = icmp eq i32 %t403, 0
  br i1 %t405, label %L6581, label %L46570
L46570:
  %t406 = load i32, ptr %t17
  %t407 = sub i32 %t406, 2
  %t408 = icmp slt i32 %t407, 0
  br i1 %t408, label %L26570, label %arith_if_zero46
arith_if_zero46:
  %t409 = icmp eq i32 %t407, 0
  br i1 %t409, label %L16570, label %L26570
L16570:
  %t410 = load i32, ptr %t11
  %t411 = add i32 %t410, 1
  store i32 %t411, ptr %t11
  br label %bb108
bb108:
  %t412 = load i32, ptr %t10
  %t413 = load i32, ptr %t15
  %t414 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t415 = alloca i32, i32 1
  %t416 = getelementptr i32, ptr %t415, i32 0
  store i32 %t413, ptr %t416
  %t417 = alloca ptr, i32 1
  %t418 = getelementptr ptr, ptr %t417, i32 0
  store ptr %t416, ptr %t418
  %t419 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t412, ptr %t414, ptr %t417, ptr %t419, i32 1, i32 0)
  br label %bb109
bb109:
  br label %L6581
L26570:
  %t420 = load i32, ptr %t12
  %t421 = add i32 %t420, 1
  store i32 %t421, ptr %t12
  br label %bb111
bb111:
  store i32 2, ptr %t18
  %t422 = load i32, ptr %t10
  %t423 = load i32, ptr %t15
  %t424 = load i32, ptr %t17
  %t425 = load i32, ptr %t18
  %t426 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t427 = alloca i32, i32 3
  %t428 = getelementptr i32, ptr %t427, i32 0
  store i32 %t423, ptr %t428
  %t429 = getelementptr i32, ptr %t427, i32 1
  store i32 %t424, ptr %t429
  %t430 = getelementptr i32, ptr %t427, i32 2
  store i32 %t425, ptr %t430
  %t431 = alloca ptr, i32 3
  %t432 = getelementptr ptr, ptr %t431, i32 0
  store ptr %t428, ptr %t432
  %t433 = getelementptr ptr, ptr %t431, i32 1
  store ptr %t429, ptr %t433
  %t434 = getelementptr ptr, ptr %t431, i32 2
  store ptr %t430, ptr %t434
  %t435 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t422, ptr %t426, ptr %t431, ptr %t435, i32 3, i32 0)
  br label %L6581
L6581:
  br label %bb114
bb114:
  store i32 658, ptr %t15
  %t436 = load i32, ptr %t14
  %t437 = icmp slt i32 %t436, 0
  br i1 %t437, label %L36580, label %arith_if_zero47
arith_if_zero47:
  %t438 = icmp eq i32 %t436, 0
  br i1 %t438, label %L6580, label %L36580
L6580:
  br label %bb117
bb117:
  %t439 = sext i32 2 to i64
  %t440 = sub i64 %t439, 1
  %t441 = mul i64 %t440, 1
  %t442 = add i64 0, %t441
  %t443 = sext i32 1 to i64
  %t444 = sub i64 %t443, 1
  %t445 = sext i32 2 to i64
  %t446 = mul i64 1, %t445
  %t447 = mul i64 %t444, %t446
  %t448 = add i64 %t442, %t447
  %t449 = getelementptr i32, ptr %t1, i64 %t448
  %t450 = load i32, ptr %t449
  store i32 %t450, ptr %t17
  br label %L46580
L36580:
  %t451 = load i32, ptr %t13
  %t452 = add i32 %t451, 1
  store i32 %t452, ptr %t13
  br label %bb120
bb120:
  %t453 = load i32, ptr %t10
  %t454 = load i32, ptr %t15
  %t455 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t456 = alloca i32, i32 1
  %t457 = getelementptr i32, ptr %t456, i32 0
  store i32 %t454, ptr %t457
  %t458 = alloca ptr, i32 1
  %t459 = getelementptr ptr, ptr %t458, i32 0
  store ptr %t457, ptr %t459
  %t460 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t453, ptr %t455, ptr %t458, ptr %t460, i32 1, i32 0)
  br label %bb121
bb121:
  %t461 = load i32, ptr %t14
  %t462 = icmp slt i32 %t461, 0
  br i1 %t462, label %L46580, label %arith_if_zero48
arith_if_zero48:
  %t463 = icmp eq i32 %t461, 0
  br i1 %t463, label %L6591, label %L46580
L46580:
  %t464 = load i32, ptr %t17
  %t465 = sub i32 %t464, 3
  %t466 = icmp slt i32 %t465, 0
  br i1 %t466, label %L26580, label %arith_if_zero49
arith_if_zero49:
  %t467 = icmp eq i32 %t465, 0
  br i1 %t467, label %L16580, label %L26580
L16580:
  %t468 = load i32, ptr %t11
  %t469 = add i32 %t468, 1
  store i32 %t469, ptr %t11
  br label %bb124
bb124:
  %t470 = load i32, ptr %t10
  %t471 = load i32, ptr %t15
  %t472 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t473 = alloca i32, i32 1
  %t474 = getelementptr i32, ptr %t473, i32 0
  store i32 %t471, ptr %t474
  %t475 = alloca ptr, i32 1
  %t476 = getelementptr ptr, ptr %t475, i32 0
  store ptr %t474, ptr %t476
  %t477 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t470, ptr %t472, ptr %t475, ptr %t477, i32 1, i32 0)
  br label %bb125
bb125:
  br label %L6591
L26580:
  %t478 = load i32, ptr %t12
  %t479 = add i32 %t478, 1
  store i32 %t479, ptr %t12
  br label %bb127
bb127:
  store i32 3, ptr %t18
  %t480 = load i32, ptr %t10
  %t481 = load i32, ptr %t15
  %t482 = load i32, ptr %t17
  %t483 = load i32, ptr %t18
  %t484 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t485 = alloca i32, i32 3
  %t486 = getelementptr i32, ptr %t485, i32 0
  store i32 %t481, ptr %t486
  %t487 = getelementptr i32, ptr %t485, i32 1
  store i32 %t482, ptr %t487
  %t488 = getelementptr i32, ptr %t485, i32 2
  store i32 %t483, ptr %t488
  %t489 = alloca ptr, i32 3
  %t490 = getelementptr ptr, ptr %t489, i32 0
  store ptr %t486, ptr %t490
  %t491 = getelementptr ptr, ptr %t489, i32 1
  store ptr %t487, ptr %t491
  %t492 = getelementptr ptr, ptr %t489, i32 2
  store ptr %t488, ptr %t492
  %t493 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t480, ptr %t484, ptr %t489, ptr %t493, i32 3, i32 0)
  br label %L6591
L6591:
  br label %bb130
bb130:
  store i32 659, ptr %t15
  %t494 = load i32, ptr %t14
  %t495 = icmp slt i32 %t494, 0
  br i1 %t495, label %L36590, label %arith_if_zero50
arith_if_zero50:
  %t496 = icmp eq i32 %t494, 0
  br i1 %t496, label %L6590, label %L36590
L6590:
  br label %bb133
bb133:
  br label %do_prelude51
do_prelude51:
  store i32 1, ptr %t16
  %t497 = icmp sle i32 1, 2
  %t498 = icmp ne i32 1, 0
  br i1 %t498, label %do_trip_range54, label %do_trip_zero_step55
do_trip_zero_step55:
  %t499 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t499, i32 266, i32 7)
  %t500 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t500)
  call void @llvm.trap()
  unreachable
do_trip_range54:
  br i1 %t497, label %do_trip_calc52, label %do_trip_empty53
do_trip_calc52:
  %t501 = sub i32 2, 1
  %t502 = add i32 %t501, 1
  %t503 = sdiv i32 %t502, 1
  %t504 = sext i32 %t503 to i64
  br label %do_trip_done56
do_trip_empty53:
  br label %do_trip_done56
do_trip_done56:
  %t505 = phi i64 [ %t504, %do_trip_calc52 ], [ 0, %do_trip_empty53 ]
  br label %do_test57
do_test57:
  %t506 = phi i64 [ 0, %do_trip_done56 ], [ %t507, %do_inc58 ]
  %t508 = icmp slt i64 %t506, %t505
  br i1 %t508, label %bb134, label %bb140
bb134:
  br label %do_prelude59
do_prelude59:
  store i32 1, ptr %t19
  %t509 = icmp sle i32 1, 2
  %t510 = icmp ne i32 1, 0
  br i1 %t510, label %do_trip_range62, label %do_trip_zero_step63
do_trip_zero_step63:
  %t511 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t511, i32 267, i32 7)
  %t512 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t512)
  call void @llvm.trap()
  unreachable
do_trip_range62:
  br i1 %t509, label %do_trip_calc60, label %do_trip_empty61
do_trip_calc60:
  %t513 = sub i32 2, 1
  %t514 = add i32 %t513, 1
  %t515 = sdiv i32 %t514, 1
  %t516 = sext i32 %t515 to i64
  br label %do_trip_done64
do_trip_empty61:
  br label %do_trip_done64
do_trip_done64:
  %t517 = phi i64 [ %t516, %do_trip_calc60 ], [ 0, %do_trip_empty61 ]
  br label %do_test65
do_test65:
  %t518 = phi i64 [ 0, %do_trip_done64 ], [ %t519, %do_inc66 ]
  %t520 = icmp slt i64 %t518, %t517
  br i1 %t520, label %bb135, label %L6594
bb135:
  br label %do_prelude67
do_prelude67:
  store i32 1, ptr %t21
  %t521 = icmp sle i32 1, 2
  %t522 = icmp ne i32 1, 0
  br i1 %t522, label %do_trip_range70, label %do_trip_zero_step71
do_trip_zero_step71:
  %t523 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t523, i32 268, i32 7)
  %t524 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t524)
  call void @llvm.trap()
  unreachable
do_trip_range70:
  br i1 %t521, label %do_trip_calc68, label %do_trip_empty69
do_trip_calc68:
  %t525 = sub i32 2, 1
  %t526 = add i32 %t525, 1
  %t527 = sdiv i32 %t526, 1
  %t528 = sext i32 %t527 to i64
  br label %do_trip_done72
do_trip_empty69:
  br label %do_trip_done72
do_trip_done72:
  %t529 = phi i64 [ %t528, %do_trip_calc68 ], [ 0, %do_trip_empty69 ]
  br label %do_test73
do_test73:
  %t530 = phi i64 [ 0, %do_trip_done72 ], [ %t531, %do_inc74 ]
  %t532 = icmp slt i64 %t530, %t529
  br i1 %t532, label %bb136, label %L6593
bb136:
  %t533 = load i32, ptr %t16
  %t534 = sext i32 %t533 to i64
  %t535 = sub i64 %t534, 1
  %t536 = mul i64 %t535, 1
  %t537 = add i64 0, %t536
  %t538 = load i32, ptr %t19
  %t539 = sext i32 %t538 to i64
  %t540 = sub i64 %t539, 1
  %t541 = sext i32 2 to i64
  %t542 = mul i64 1, %t541
  %t543 = mul i64 %t540, %t542
  %t544 = add i64 %t537, %t543
  %t545 = load i32, ptr %t21
  %t546 = sext i32 %t545 to i64
  %t547 = sub i64 %t546, 1
  %t548 = sext i32 2 to i64
  %t549 = mul i64 1, %t548
  %t550 = sext i32 2 to i64
  %t551 = mul i64 %t549, %t550
  %t552 = mul i64 %t547, %t551
  %t553 = add i64 %t544, %t552
  %t554 = getelementptr i32, ptr %t0, i64 %t553
  %t555 = load i32, ptr %t16
  %t556 = load i32, ptr %t19
  %t557 = add i32 %t555, %t556
  %t558 = load i32, ptr %t21
  %t559 = add i32 %t557, %t558
  store i32 %t559, ptr %t554
  br label %L6592
L6592:
  br label %do_inc74
do_inc74:
  %t560 = load i32, ptr %t21
  %t561 = add i32 %t560, 1
  store i32 %t561, ptr %t21
  %t531 = add i64 %t530, 1
  br label %do_test73
L6593:
  br label %do_inc66
do_inc66:
  %t562 = load i32, ptr %t19
  %t563 = add i32 %t562, 1
  store i32 %t563, ptr %t19
  %t519 = add i64 %t518, 1
  br label %do_test65
L6594:
  br label %do_inc58
do_inc58:
  %t564 = load i32, ptr %t16
  %t565 = add i32 %t564, 1
  store i32 %t565, ptr %t16
  %t507 = add i64 %t506, 1
  br label %do_test57
bb140:
  %t566 = sext i32 1 to i64
  %t567 = sub i64 %t566, 1
  %t568 = mul i64 %t567, 1
  %t569 = add i64 0, %t568
  %t570 = sext i32 1 to i64
  %t571 = sub i64 %t570, 1
  %t572 = sext i32 2 to i64
  %t573 = mul i64 1, %t572
  %t574 = mul i64 %t571, %t573
  %t575 = add i64 %t569, %t574
  %t576 = sext i32 2 to i64
  %t577 = sub i64 %t576, 1
  %t578 = sext i32 2 to i64
  %t579 = mul i64 1, %t578
  %t580 = sext i32 2 to i64
  %t581 = mul i64 %t579, %t580
  %t582 = mul i64 %t577, %t581
  %t583 = add i64 %t575, %t582
  %t584 = getelementptr i32, ptr %t0, i64 %t583
  %t585 = load i32, ptr %t584
  store i32 %t585, ptr %t17
  br label %L46590
L36590:
  %t586 = load i32, ptr %t13
  %t587 = add i32 %t586, 1
  store i32 %t587, ptr %t13
  br label %bb143
bb143:
  %t588 = load i32, ptr %t10
  %t589 = load i32, ptr %t15
  %t590 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t591 = alloca i32, i32 1
  %t592 = getelementptr i32, ptr %t591, i32 0
  store i32 %t589, ptr %t592
  %t593 = alloca ptr, i32 1
  %t594 = getelementptr ptr, ptr %t593, i32 0
  store ptr %t592, ptr %t594
  %t595 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t588, ptr %t590, ptr %t593, ptr %t595, i32 1, i32 0)
  br label %bb144
bb144:
  %t596 = load i32, ptr %t14
  %t597 = icmp slt i32 %t596, 0
  br i1 %t597, label %L46590, label %arith_if_zero75
arith_if_zero75:
  %t598 = icmp eq i32 %t596, 0
  br i1 %t598, label %L6601, label %L46590
L46590:
  %t599 = load i32, ptr %t17
  %t600 = sub i32 %t599, 4
  %t601 = icmp slt i32 %t600, 0
  br i1 %t601, label %L26590, label %arith_if_zero76
arith_if_zero76:
  %t602 = icmp eq i32 %t600, 0
  br i1 %t602, label %L16590, label %L26590
L16590:
  %t603 = load i32, ptr %t11
  %t604 = add i32 %t603, 1
  store i32 %t604, ptr %t11
  br label %bb147
bb147:
  %t605 = load i32, ptr %t10
  %t606 = load i32, ptr %t15
  %t607 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t608 = alloca i32, i32 1
  %t609 = getelementptr i32, ptr %t608, i32 0
  store i32 %t606, ptr %t609
  %t610 = alloca ptr, i32 1
  %t611 = getelementptr ptr, ptr %t610, i32 0
  store ptr %t609, ptr %t611
  %t612 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t605, ptr %t607, ptr %t610, ptr %t612, i32 1, i32 0)
  br label %bb148
bb148:
  br label %L6601
L26590:
  %t613 = load i32, ptr %t12
  %t614 = add i32 %t613, 1
  store i32 %t614, ptr %t12
  br label %bb150
bb150:
  store i32 4, ptr %t18
  %t615 = load i32, ptr %t10
  %t616 = load i32, ptr %t15
  %t617 = load i32, ptr %t17
  %t618 = load i32, ptr %t18
  %t619 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t620 = alloca i32, i32 3
  %t621 = getelementptr i32, ptr %t620, i32 0
  store i32 %t616, ptr %t621
  %t622 = getelementptr i32, ptr %t620, i32 1
  store i32 %t617, ptr %t622
  %t623 = getelementptr i32, ptr %t620, i32 2
  store i32 %t618, ptr %t623
  %t624 = alloca ptr, i32 3
  %t625 = getelementptr ptr, ptr %t624, i32 0
  store ptr %t621, ptr %t625
  %t626 = getelementptr ptr, ptr %t624, i32 1
  store ptr %t622, ptr %t626
  %t627 = getelementptr ptr, ptr %t624, i32 2
  store ptr %t623, ptr %t627
  %t628 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t615, ptr %t619, ptr %t624, ptr %t628, i32 3, i32 0)
  br label %L6601
L6601:
  br label %bb153
bb153:
  store i32 660, ptr %t15
  %t629 = load i32, ptr %t14
  %t630 = icmp slt i32 %t629, 0
  br i1 %t630, label %L36600, label %arith_if_zero77
arith_if_zero77:
  %t631 = icmp eq i32 %t629, 0
  br i1 %t631, label %L6600, label %L36600
L6600:
  br label %bb156
bb156:
  %t632 = sext i32 2 to i64
  %t633 = sub i64 %t632, 1
  %t634 = mul i64 %t633, 1
  %t635 = add i64 0, %t634
  %t636 = sext i32 2 to i64
  %t637 = sub i64 %t636, 1
  %t638 = sext i32 2 to i64
  %t639 = mul i64 1, %t638
  %t640 = mul i64 %t637, %t639
  %t641 = add i64 %t635, %t640
  %t642 = sext i32 2 to i64
  %t643 = sub i64 %t642, 1
  %t644 = sext i32 2 to i64
  %t645 = mul i64 1, %t644
  %t646 = sext i32 2 to i64
  %t647 = mul i64 %t645, %t646
  %t648 = mul i64 %t643, %t647
  %t649 = add i64 %t641, %t648
  %t650 = getelementptr i32, ptr %t0, i64 %t649
  %t651 = load i32, ptr %t650
  store i32 %t651, ptr %t17
  br label %L46600
L36600:
  %t652 = load i32, ptr %t13
  %t653 = add i32 %t652, 1
  store i32 %t653, ptr %t13
  br label %bb159
bb159:
  %t654 = load i32, ptr %t10
  %t655 = load i32, ptr %t15
  %t656 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t657 = alloca i32, i32 1
  %t658 = getelementptr i32, ptr %t657, i32 0
  store i32 %t655, ptr %t658
  %t659 = alloca ptr, i32 1
  %t660 = getelementptr ptr, ptr %t659, i32 0
  store ptr %t658, ptr %t660
  %t661 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t654, ptr %t656, ptr %t659, ptr %t661, i32 1, i32 0)
  br label %bb160
bb160:
  %t662 = load i32, ptr %t14
  %t663 = icmp slt i32 %t662, 0
  br i1 %t663, label %L46600, label %arith_if_zero78
arith_if_zero78:
  %t664 = icmp eq i32 %t662, 0
  br i1 %t664, label %L6611, label %L46600
L46600:
  %t665 = load i32, ptr %t17
  %t666 = sub i32 %t665, 6
  %t667 = icmp slt i32 %t666, 0
  br i1 %t667, label %L26600, label %arith_if_zero79
arith_if_zero79:
  %t668 = icmp eq i32 %t666, 0
  br i1 %t668, label %L16600, label %L26600
L16600:
  %t669 = load i32, ptr %t11
  %t670 = add i32 %t669, 1
  store i32 %t670, ptr %t11
  br label %bb163
bb163:
  %t671 = load i32, ptr %t10
  %t672 = load i32, ptr %t15
  %t673 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t674 = alloca i32, i32 1
  %t675 = getelementptr i32, ptr %t674, i32 0
  store i32 %t672, ptr %t675
  %t676 = alloca ptr, i32 1
  %t677 = getelementptr ptr, ptr %t676, i32 0
  store ptr %t675, ptr %t677
  %t678 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t671, ptr %t673, ptr %t676, ptr %t678, i32 1, i32 0)
  br label %bb164
bb164:
  br label %L6611
L26600:
  %t679 = load i32, ptr %t12
  %t680 = add i32 %t679, 1
  store i32 %t680, ptr %t12
  br label %bb166
bb166:
  store i32 6, ptr %t18
  %t681 = load i32, ptr %t10
  %t682 = load i32, ptr %t15
  %t683 = load i32, ptr %t17
  %t684 = load i32, ptr %t18
  %t685 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t686 = alloca i32, i32 3
  %t687 = getelementptr i32, ptr %t686, i32 0
  store i32 %t682, ptr %t687
  %t688 = getelementptr i32, ptr %t686, i32 1
  store i32 %t683, ptr %t688
  %t689 = getelementptr i32, ptr %t686, i32 2
  store i32 %t684, ptr %t689
  %t690 = alloca ptr, i32 3
  %t691 = getelementptr ptr, ptr %t690, i32 0
  store ptr %t687, ptr %t691
  %t692 = getelementptr ptr, ptr %t690, i32 1
  store ptr %t688, ptr %t692
  %t693 = getelementptr ptr, ptr %t690, i32 2
  store ptr %t689, ptr %t693
  %t694 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t681, ptr %t685, ptr %t690, ptr %t694, i32 3, i32 0)
  br label %L6611
L6611:
  br label %bb169
bb169:
  store i32 661, ptr %t15
  %t695 = load i32, ptr %t14
  %t696 = icmp slt i32 %t695, 0
  br i1 %t696, label %L36610, label %arith_if_zero80
arith_if_zero80:
  %t697 = icmp eq i32 %t695, 0
  br i1 %t697, label %L6610, label %L36610
L6610:
  br label %bb172
bb172:
  br label %do_prelude81
do_prelude81:
  store i32 1, ptr %t16
  %t698 = icmp sle i32 1, 2
  %t699 = icmp ne i32 1, 0
  br i1 %t699, label %do_trip_range84, label %do_trip_zero_step85
do_trip_zero_step85:
  %t700 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t700, i32 321, i32 7)
  %t701 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t701)
  call void @llvm.trap()
  unreachable
do_trip_range84:
  br i1 %t698, label %do_trip_calc82, label %do_trip_empty83
do_trip_calc82:
  %t702 = sub i32 2, 1
  %t703 = add i32 %t702, 1
  %t704 = sdiv i32 %t703, 1
  %t705 = sext i32 %t704 to i64
  br label %do_trip_done86
do_trip_empty83:
  br label %do_trip_done86
do_trip_done86:
  %t706 = phi i64 [ %t705, %do_trip_calc82 ], [ 0, %do_trip_empty83 ]
  br label %do_test87
do_test87:
  %t707 = phi i64 [ 0, %do_trip_done86 ], [ %t708, %do_inc88 ]
  %t709 = icmp slt i64 %t707, %t706
  br i1 %t709, label %bb173, label %bb176
bb173:
  br label %do_prelude89
do_prelude89:
  store i32 1, ptr %t19
  %t710 = icmp sle i32 1, 2
  %t711 = icmp ne i32 1, 0
  br i1 %t711, label %do_trip_range92, label %do_trip_zero_step93
do_trip_zero_step93:
  %t712 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t712, i32 322, i32 7)
  %t713 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t713)
  call void @llvm.trap()
  unreachable
do_trip_range92:
  br i1 %t710, label %do_trip_calc90, label %do_trip_empty91
do_trip_calc90:
  %t714 = sub i32 2, 1
  %t715 = add i32 %t714, 1
  %t716 = sdiv i32 %t715, 1
  %t717 = sext i32 %t716 to i64
  br label %do_trip_done94
do_trip_empty91:
  br label %do_trip_done94
do_trip_done94:
  %t718 = phi i64 [ %t717, %do_trip_calc90 ], [ 0, %do_trip_empty91 ]
  br label %do_test95
do_test95:
  %t719 = phi i64 [ 0, %do_trip_done94 ], [ %t720, %do_inc96 ]
  %t721 = icmp slt i64 %t719, %t718
  br i1 %t721, label %bb174, label %do_inc88
bb174:
  br label %do_prelude97
do_prelude97:
  store i32 1, ptr %t21
  %t722 = icmp sle i32 1, 2
  %t723 = icmp ne i32 1, 0
  br i1 %t723, label %do_trip_range100, label %do_trip_zero_step101
do_trip_zero_step101:
  %t724 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t724, i32 323, i32 7)
  %t725 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t725)
  call void @llvm.trap()
  unreachable
do_trip_range100:
  br i1 %t722, label %do_trip_calc98, label %do_trip_empty99
do_trip_calc98:
  %t726 = sub i32 2, 1
  %t727 = add i32 %t726, 1
  %t728 = sdiv i32 %t727, 1
  %t729 = sext i32 %t728 to i64
  br label %do_trip_done102
do_trip_empty99:
  br label %do_trip_done102
do_trip_done102:
  %t730 = phi i64 [ %t729, %do_trip_calc98 ], [ 0, %do_trip_empty99 ]
  br label %do_test103
do_test103:
  %t731 = phi i64 [ 0, %do_trip_done102 ], [ %t732, %do_inc104 ]
  %t733 = icmp slt i64 %t731, %t730
  br i1 %t733, label %L6612, label %do_inc96
L6612:
  %t734 = load i32, ptr %t16
  %t735 = sext i32 %t734 to i64
  %t736 = sub i64 %t735, 1
  %t737 = mul i64 %t736, 1
  %t738 = add i64 0, %t737
  %t739 = load i32, ptr %t19
  %t740 = sext i32 %t739 to i64
  %t741 = sub i64 %t740, 1
  %t742 = sext i32 2 to i64
  %t743 = mul i64 1, %t742
  %t744 = mul i64 %t741, %t743
  %t745 = add i64 %t738, %t744
  %t746 = load i32, ptr %t21
  %t747 = sext i32 %t746 to i64
  %t748 = sub i64 %t747, 1
  %t749 = sext i32 2 to i64
  %t750 = mul i64 1, %t749
  %t751 = sext i32 2 to i64
  %t752 = mul i64 %t750, %t751
  %t753 = mul i64 %t748, %t752
  %t754 = add i64 %t745, %t753
  %t755 = getelementptr i32, ptr %t22, i64 %t754
  %t756 = load i32, ptr %t16
  %t757 = sext i32 %t756 to i64
  %t758 = sub i64 %t757, 1
  %t759 = mul i64 %t758, 1
  %t760 = add i64 0, %t759
  %t761 = load i32, ptr %t19
  %t762 = sext i32 %t761 to i64
  %t763 = sub i64 %t762, 1
  %t764 = sext i32 2 to i64
  %t765 = mul i64 1, %t764
  %t766 = mul i64 %t763, %t765
  %t767 = add i64 %t760, %t766
  %t768 = load i32, ptr %t21
  %t769 = sext i32 %t768 to i64
  %t770 = sub i64 %t769, 1
  %t771 = sext i32 2 to i64
  %t772 = mul i64 1, %t771
  %t773 = sext i32 2 to i64
  %t774 = mul i64 %t772, %t773
  %t775 = mul i64 %t770, %t774
  %t776 = add i64 %t767, %t775
  %t777 = getelementptr i32, ptr %t0, i64 %t776
  %t778 = load i32, ptr %t777
  %t779 = sub i32 0, %t778
  store i32 %t779, ptr %t755
  br label %do_inc104
do_inc104:
  %t780 = load i32, ptr %t21
  %t781 = add i32 %t780, 1
  store i32 %t781, ptr %t21
  %t732 = add i64 %t731, 1
  br label %do_test103
do_inc96:
  %t782 = load i32, ptr %t19
  %t783 = add i32 %t782, 1
  store i32 %t783, ptr %t19
  %t720 = add i64 %t719, 1
  br label %do_test95
do_inc88:
  %t784 = load i32, ptr %t16
  %t785 = add i32 %t784, 1
  store i32 %t785, ptr %t16
  %t708 = add i64 %t707, 1
  br label %do_test87
bb176:
  %t786 = sext i32 1 to i64
  %t787 = sub i64 %t786, 1
  %t788 = mul i64 %t787, 1
  %t789 = add i64 0, %t788
  %t790 = sext i32 1 to i64
  %t791 = sub i64 %t790, 1
  %t792 = sext i32 2 to i64
  %t793 = mul i64 1, %t792
  %t794 = mul i64 %t791, %t793
  %t795 = add i64 %t789, %t794
  %t796 = sext i32 2 to i64
  %t797 = sub i64 %t796, 1
  %t798 = sext i32 2 to i64
  %t799 = mul i64 1, %t798
  %t800 = sext i32 2 to i64
  %t801 = mul i64 %t799, %t800
  %t802 = mul i64 %t797, %t801
  %t803 = add i64 %t795, %t802
  %t804 = getelementptr i32, ptr %t22, i64 %t803
  %t805 = load i32, ptr %t804
  store i32 %t805, ptr %t17
  br label %L46610
L36610:
  %t806 = load i32, ptr %t13
  %t807 = add i32 %t806, 1
  store i32 %t807, ptr %t13
  br label %bb179
bb179:
  %t808 = load i32, ptr %t10
  %t809 = load i32, ptr %t15
  %t810 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t811 = alloca i32, i32 1
  %t812 = getelementptr i32, ptr %t811, i32 0
  store i32 %t809, ptr %t812
  %t813 = alloca ptr, i32 1
  %t814 = getelementptr ptr, ptr %t813, i32 0
  store ptr %t812, ptr %t814
  %t815 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t808, ptr %t810, ptr %t813, ptr %t815, i32 1, i32 0)
  br label %bb180
bb180:
  %t816 = load i32, ptr %t14
  %t817 = icmp slt i32 %t816, 0
  br i1 %t817, label %L46610, label %arith_if_zero105
arith_if_zero105:
  %t818 = icmp eq i32 %t816, 0
  br i1 %t818, label %L6621, label %L46610
L46610:
  %t819 = load i32, ptr %t17
  %t820 = add i32 %t819, 4
  %t821 = icmp slt i32 %t820, 0
  br i1 %t821, label %L26610, label %arith_if_zero106
arith_if_zero106:
  %t822 = icmp eq i32 %t820, 0
  br i1 %t822, label %L16610, label %L26610
L16610:
  %t823 = load i32, ptr %t11
  %t824 = add i32 %t823, 1
  store i32 %t824, ptr %t11
  br label %bb183
bb183:
  %t825 = load i32, ptr %t10
  %t826 = load i32, ptr %t15
  %t827 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t828 = alloca i32, i32 1
  %t829 = getelementptr i32, ptr %t828, i32 0
  store i32 %t826, ptr %t829
  %t830 = alloca ptr, i32 1
  %t831 = getelementptr ptr, ptr %t830, i32 0
  store ptr %t829, ptr %t831
  %t832 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t825, ptr %t827, ptr %t830, ptr %t832, i32 1, i32 0)
  br label %bb184
bb184:
  br label %L6621
L26610:
  %t833 = load i32, ptr %t12
  %t834 = add i32 %t833, 1
  store i32 %t834, ptr %t12
  br label %bb186
bb186:
  %t835 = sub i32 0, 4
  store i32 %t835, ptr %t18
  %t836 = load i32, ptr %t10
  %t837 = load i32, ptr %t15
  %t838 = load i32, ptr %t17
  %t839 = load i32, ptr %t18
  %t840 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t841 = alloca i32, i32 3
  %t842 = getelementptr i32, ptr %t841, i32 0
  store i32 %t837, ptr %t842
  %t843 = getelementptr i32, ptr %t841, i32 1
  store i32 %t838, ptr %t843
  %t844 = getelementptr i32, ptr %t841, i32 2
  store i32 %t839, ptr %t844
  %t845 = alloca ptr, i32 3
  %t846 = getelementptr ptr, ptr %t845, i32 0
  store ptr %t842, ptr %t846
  %t847 = getelementptr ptr, ptr %t845, i32 1
  store ptr %t843, ptr %t847
  %t848 = getelementptr ptr, ptr %t845, i32 2
  store ptr %t844, ptr %t848
  %t849 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t836, ptr %t840, ptr %t845, ptr %t849, i32 3, i32 0)
  br label %L6621
L6621:
  br label %bb189
bb189:
  store i32 662, ptr %t15
  %t850 = load i32, ptr %t14
  %t851 = icmp slt i32 %t850, 0
  br i1 %t851, label %L36620, label %arith_if_zero107
arith_if_zero107:
  %t852 = icmp eq i32 %t850, 0
  br i1 %t852, label %L6620, label %L36620
L6620:
  br label %bb192
bb192:
  br label %do_prelude108
do_prelude108:
  store i32 1, ptr %t21
  %t853 = icmp sle i32 1, 2
  %t854 = icmp ne i32 1, 0
  br i1 %t854, label %do_trip_range111, label %do_trip_zero_step112
do_trip_zero_step112:
  %t855 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t855, i32 349, i32 7)
  %t856 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t856)
  call void @llvm.trap()
  unreachable
do_trip_range111:
  br i1 %t853, label %do_trip_calc109, label %do_trip_empty110
do_trip_calc109:
  %t857 = sub i32 2, 1
  %t858 = add i32 %t857, 1
  %t859 = sdiv i32 %t858, 1
  %t860 = sext i32 %t859 to i64
  br label %do_trip_done113
do_trip_empty110:
  br label %do_trip_done113
do_trip_done113:
  %t861 = phi i64 [ %t860, %do_trip_calc109 ], [ 0, %do_trip_empty110 ]
  br label %do_test114
do_test114:
  %t862 = phi i64 [ 0, %do_trip_done113 ], [ %t863, %do_inc115 ]
  %t864 = icmp slt i64 %t862, %t861
  br i1 %t864, label %bb193, label %bb197
bb193:
  br label %do_prelude116
do_prelude116:
  store i32 1, ptr %t16
  %t865 = icmp sle i32 1, 2
  %t866 = icmp ne i32 1, 0
  br i1 %t866, label %do_trip_range119, label %do_trip_zero_step120
do_trip_zero_step120:
  %t867 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t867, i32 350, i32 7)
  %t868 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t868)
  call void @llvm.trap()
  unreachable
do_trip_range119:
  br i1 %t865, label %do_trip_calc117, label %do_trip_empty118
do_trip_calc117:
  %t869 = sub i32 2, 1
  %t870 = add i32 %t869, 1
  %t871 = sdiv i32 %t870, 1
  %t872 = sext i32 %t871 to i64
  br label %do_trip_done121
do_trip_empty118:
  br label %do_trip_done121
do_trip_done121:
  %t873 = phi i64 [ %t872, %do_trip_calc117 ], [ 0, %do_trip_empty118 ]
  br label %do_test122
do_test122:
  %t874 = phi i64 [ 0, %do_trip_done121 ], [ %t875, %do_inc123 ]
  %t876 = icmp slt i64 %t874, %t873
  br i1 %t876, label %bb194, label %do_inc115
bb194:
  br label %do_prelude124
do_prelude124:
  store i32 1, ptr %t19
  %t877 = icmp sle i32 1, 2
  %t878 = icmp ne i32 1, 0
  br i1 %t878, label %do_trip_range127, label %do_trip_zero_step128
do_trip_zero_step128:
  %t879 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t879, i32 351, i32 7)
  %t880 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t880)
  call void @llvm.trap()
  unreachable
do_trip_range127:
  br i1 %t877, label %do_trip_calc125, label %do_trip_empty126
do_trip_calc125:
  %t881 = sub i32 2, 1
  %t882 = add i32 %t881, 1
  %t883 = sdiv i32 %t882, 1
  %t884 = sext i32 %t883 to i64
  br label %do_trip_done129
do_trip_empty126:
  br label %do_trip_done129
do_trip_done129:
  %t885 = phi i64 [ %t884, %do_trip_calc125 ], [ 0, %do_trip_empty126 ]
  br label %do_test130
do_test130:
  %t886 = phi i64 [ 0, %do_trip_done129 ], [ %t887, %do_inc131 ]
  %t888 = icmp slt i64 %t886, %t885
  br i1 %t888, label %bb195, label %do_inc123
bb195:
  %t889 = load i32, ptr %t16
  %t890 = sext i32 %t889 to i64
  %t891 = sub i64 %t890, 1
  %t892 = mul i64 %t891, 1
  %t893 = add i64 0, %t892
  %t894 = load i32, ptr %t19
  %t895 = sext i32 %t894 to i64
  %t896 = sub i64 %t895, 1
  %t897 = sext i32 2 to i64
  %t898 = mul i64 1, %t897
  %t899 = mul i64 %t896, %t898
  %t900 = add i64 %t893, %t899
  %t901 = load i32, ptr %t21
  %t902 = sext i32 %t901 to i64
  %t903 = sub i64 %t902, 1
  %t904 = sext i32 2 to i64
  %t905 = mul i64 1, %t904
  %t906 = sext i32 2 to i64
  %t907 = mul i64 %t905, %t906
  %t908 = mul i64 %t903, %t907
  %t909 = add i64 %t900, %t908
  %t910 = getelementptr i32, ptr %t24, i64 %t909
  %t911 = zext i1 0 to i32
  store i32 %t911, ptr %t910
  br label %L6622
L6622:
  br label %do_inc131
do_inc131:
  %t912 = load i32, ptr %t19
  %t913 = add i32 %t912, 1
  store i32 %t913, ptr %t19
  %t887 = add i64 %t886, 1
  br label %do_test130
do_inc123:
  %t914 = load i32, ptr %t16
  %t915 = add i32 %t914, 1
  store i32 %t915, ptr %t16
  %t875 = add i64 %t874, 1
  br label %do_test122
do_inc115:
  %t916 = load i32, ptr %t21
  %t917 = add i32 %t916, 1
  store i32 %t917, ptr %t21
  %t863 = add i64 %t862, 1
  br label %do_test114
bb197:
  store i32 1, ptr %t20
  %t918 = sext i32 2 to i64
  %t919 = sub i64 %t918, 1
  %t920 = mul i64 %t919, 1
  %t921 = add i64 0, %t920
  %t922 = sext i32 1 to i64
  %t923 = sub i64 %t922, 1
  %t924 = sext i32 2 to i64
  %t925 = mul i64 1, %t924
  %t926 = mul i64 %t923, %t925
  %t927 = add i64 %t921, %t926
  %t928 = sext i32 2 to i64
  %t929 = sub i64 %t928, 1
  %t930 = sext i32 2 to i64
  %t931 = mul i64 1, %t930
  %t932 = sext i32 2 to i64
  %t933 = mul i64 %t931, %t932
  %t934 = mul i64 %t929, %t933
  %t935 = add i64 %t927, %t934
  %t936 = getelementptr i32, ptr %t24, i64 %t935
  %t937 = load i32, ptr %t936
  %t938 = trunc i32 %t937 to i1
  br i1 %t938, label %if_then132, label %bb199
if_then132:
  store i32 0, ptr %t20
  br label %bb199
bb199:
  br label %L46620
L36620:
  %t939 = load i32, ptr %t13
  %t940 = add i32 %t939, 1
  store i32 %t940, ptr %t13
  br label %bb201
bb201:
  %t941 = load i32, ptr %t10
  %t942 = load i32, ptr %t15
  %t943 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t944 = alloca i32, i32 1
  %t945 = getelementptr i32, ptr %t944, i32 0
  store i32 %t942, ptr %t945
  %t946 = alloca ptr, i32 1
  %t947 = getelementptr ptr, ptr %t946, i32 0
  store ptr %t945, ptr %t947
  %t948 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t941, ptr %t943, ptr %t946, ptr %t948, i32 1, i32 0)
  br label %bb202
bb202:
  %t949 = load i32, ptr %t14
  %t950 = icmp slt i32 %t949, 0
  br i1 %t950, label %L46620, label %arith_if_zero133
arith_if_zero133:
  %t951 = icmp eq i32 %t949, 0
  br i1 %t951, label %L6631, label %L46620
L46620:
  %t952 = load i32, ptr %t20
  %t953 = sub i32 %t952, 1
  %t954 = icmp slt i32 %t953, 0
  br i1 %t954, label %L26620, label %arith_if_zero134
arith_if_zero134:
  %t955 = icmp eq i32 %t953, 0
  br i1 %t955, label %L16620, label %L26620
L16620:
  %t956 = load i32, ptr %t11
  %t957 = add i32 %t956, 1
  store i32 %t957, ptr %t11
  br label %bb205
bb205:
  %t958 = load i32, ptr %t10
  %t959 = load i32, ptr %t15
  %t960 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t961 = alloca i32, i32 1
  %t962 = getelementptr i32, ptr %t961, i32 0
  store i32 %t959, ptr %t962
  %t963 = alloca ptr, i32 1
  %t964 = getelementptr ptr, ptr %t963, i32 0
  store ptr %t962, ptr %t964
  %t965 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t958, ptr %t960, ptr %t963, ptr %t965, i32 1, i32 0)
  br label %bb206
bb206:
  br label %L6631
L26620:
  %t966 = load i32, ptr %t12
  %t967 = add i32 %t966, 1
  store i32 %t967, ptr %t12
  br label %bb208
bb208:
  %t968 = load i32, ptr %t20
  store i32 %t968, ptr %t17
  store i32 1, ptr %t18
  %t969 = load i32, ptr %t10
  %t970 = load i32, ptr %t15
  %t971 = load i32, ptr %t17
  %t972 = load i32, ptr %t18
  %t973 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t974 = alloca i32, i32 3
  %t975 = getelementptr i32, ptr %t974, i32 0
  store i32 %t970, ptr %t975
  %t976 = getelementptr i32, ptr %t974, i32 1
  store i32 %t971, ptr %t976
  %t977 = getelementptr i32, ptr %t974, i32 2
  store i32 %t972, ptr %t977
  %t978 = alloca ptr, i32 3
  %t979 = getelementptr ptr, ptr %t978, i32 0
  store ptr %t975, ptr %t979
  %t980 = getelementptr ptr, ptr %t978, i32 1
  store ptr %t976, ptr %t980
  %t981 = getelementptr ptr, ptr %t978, i32 2
  store ptr %t977, ptr %t981
  %t982 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t969, ptr %t973, ptr %t978, ptr %t982, i32 3, i32 0)
  br label %L6631
L6631:
  br label %bb212
bb212:
  store i32 665, ptr %t15
  %t983 = load i32, ptr %t14
  %t984 = icmp slt i32 %t983, 0
  br i1 %t984, label %L36650, label %arith_if_zero135
arith_if_zero135:
  %t985 = icmp eq i32 %t983, 0
  br i1 %t985, label %L6650, label %L36650
L6650:
  br label %bb215
bb215:
  %t986 = sext i32 2 to i64
  %t987 = sub i64 %t986, 1
  %t988 = mul i64 %t987, 1
  %t989 = add i64 0, %t988
  %t990 = sext i32 2 to i64
  %t991 = sub i64 %t990, 1
  %t992 = sext i32 2 to i64
  %t993 = mul i64 1, %t992
  %t994 = mul i64 %t991, %t993
  %t995 = add i64 %t989, %t994
  %t996 = sext i32 2 to i64
  %t997 = sub i64 %t996, 1
  %t998 = sext i32 2 to i64
  %t999 = mul i64 1, %t998
  %t1000 = sext i32 2 to i64
  %t1001 = mul i64 %t999, %t1000
  %t1002 = mul i64 %t997, %t1001
  %t1003 = add i64 %t995, %t1002
  %t1004 = getelementptr float, ptr %t6, i64 %t1003
  store float 5.0e-1, ptr %t1004
  %t1005 = sext i32 2 to i64
  %t1006 = sub i64 %t1005, 1
  %t1007 = mul i64 %t1006, 1
  %t1008 = add i64 0, %t1007
  %t1009 = sext i32 4 to i64
  %t1010 = sub i64 %t1009, 1
  %t1011 = sext i32 2 to i64
  %t1012 = mul i64 1, %t1011
  %t1013 = mul i64 %t1010, %t1012
  %t1014 = add i64 %t1008, %t1013
  %t1015 = getelementptr float, ptr %t7, i64 %t1014
  store float 5.0e-1, ptr %t1015
  %t1016 = sext i32 8 to i64
  %t1017 = sub i64 %t1016, 1
  %t1018 = mul i64 %t1017, 1
  %t1019 = add i64 0, %t1018
  %t1020 = getelementptr float, ptr %t8, i64 %t1019
  store float 5.0e-1, ptr %t1020
  %t1021 = sext i32 8 to i64
  %t1022 = sub i64 %t1021, 1
  %t1023 = mul i64 %t1022, 1
  %t1024 = add i64 0, %t1023
  %t1025 = getelementptr i32, ptr %t5, i64 %t1024
  %t1026 = sext i32 2 to i64
  %t1027 = sub i64 %t1026, 1
  %t1028 = mul i64 %t1027, 1
  %t1029 = add i64 0, %t1028
  %t1030 = sext i32 2 to i64
  %t1031 = sub i64 %t1030, 1
  %t1032 = sext i32 2 to i64
  %t1033 = mul i64 1, %t1032
  %t1034 = mul i64 %t1031, %t1033
  %t1035 = add i64 %t1029, %t1034
  %t1036 = sext i32 2 to i64
  %t1037 = sub i64 %t1036, 1
  %t1038 = sext i32 2 to i64
  %t1039 = mul i64 1, %t1038
  %t1040 = sext i32 2 to i64
  %t1041 = mul i64 %t1039, %t1040
  %t1042 = mul i64 %t1037, %t1041
  %t1043 = add i64 %t1035, %t1042
  %t1044 = getelementptr float, ptr %t6, i64 %t1043
  %t1045 = load float, ptr %t1044
  %t1046 = sext i32 2 to i64
  %t1047 = sub i64 %t1046, 1
  %t1048 = mul i64 %t1047, 1
  %t1049 = add i64 0, %t1048
  %t1050 = sext i32 4 to i64
  %t1051 = sub i64 %t1050, 1
  %t1052 = sext i32 2 to i64
  %t1053 = mul i64 1, %t1052
  %t1054 = mul i64 %t1051, %t1053
  %t1055 = add i64 %t1049, %t1054
  %t1056 = getelementptr float, ptr %t7, i64 %t1055
  %t1057 = load float, ptr %t1056
  %t1058 = fadd float %t1045, %t1057
  %t1059 = sext i32 8 to i64
  %t1060 = sub i64 %t1059, 1
  %t1061 = mul i64 %t1060, 1
  %t1062 = add i64 0, %t1061
  %t1063 = getelementptr float, ptr %t8, i64 %t1062
  %t1064 = load float, ptr %t1063
  %t1065 = fadd float %t1058, %t1064
  %t1066 = fmul float %t1065, 2.0e0
  %t1067 = fptosi float %t1066 to i32
  store i32 %t1067, ptr %t1025
  store i32 0, ptr %t20
  %t1068 = sext i32 8 to i64
  %t1069 = sub i64 %t1068, 1
  %t1070 = mul i64 %t1069, 1
  %t1071 = add i64 0, %t1070
  %t1072 = getelementptr i32, ptr %t5, i64 %t1071
  %t1073 = load i32, ptr %t1072
  %t1074 = icmp eq i32 %t1073, 3
  br i1 %t1074, label %if_then136, label %bb221
if_then136:
  store i32 1, ptr %t20
  br label %bb221
bb221:
  br label %L46650
L36650:
  %t1075 = load i32, ptr %t13
  %t1076 = add i32 %t1075, 1
  store i32 %t1076, ptr %t13
  br label %bb223
bb223:
  %t1077 = load i32, ptr %t10
  %t1078 = load i32, ptr %t15
  %t1079 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t1080 = alloca i32, i32 1
  %t1081 = getelementptr i32, ptr %t1080, i32 0
  store i32 %t1078, ptr %t1081
  %t1082 = alloca ptr, i32 1
  %t1083 = getelementptr ptr, ptr %t1082, i32 0
  store ptr %t1081, ptr %t1083
  %t1084 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1077, ptr %t1079, ptr %t1082, ptr %t1084, i32 1, i32 0)
  br label %bb224
bb224:
  %t1085 = load i32, ptr %t14
  %t1086 = icmp slt i32 %t1085, 0
  br i1 %t1086, label %L46650, label %arith_if_zero137
arith_if_zero137:
  %t1087 = icmp eq i32 %t1085, 0
  br i1 %t1087, label %L6661, label %L46650
L46650:
  %t1088 = load i32, ptr %t20
  %t1089 = sub i32 %t1088, 1
  %t1090 = icmp slt i32 %t1089, 0
  br i1 %t1090, label %L26650, label %arith_if_zero138
arith_if_zero138:
  %t1091 = icmp eq i32 %t1089, 0
  br i1 %t1091, label %L16650, label %L26650
L16650:
  %t1092 = load i32, ptr %t11
  %t1093 = add i32 %t1092, 1
  store i32 %t1093, ptr %t11
  br label %bb227
bb227:
  %t1094 = load i32, ptr %t10
  %t1095 = load i32, ptr %t15
  %t1096 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1097 = alloca i32, i32 1
  %t1098 = getelementptr i32, ptr %t1097, i32 0
  store i32 %t1095, ptr %t1098
  %t1099 = alloca ptr, i32 1
  %t1100 = getelementptr ptr, ptr %t1099, i32 0
  store ptr %t1098, ptr %t1100
  %t1101 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1094, ptr %t1096, ptr %t1099, ptr %t1101, i32 1, i32 0)
  br label %bb228
bb228:
  br label %L6661
L26650:
  %t1102 = load i32, ptr %t12
  %t1103 = add i32 %t1102, 1
  store i32 %t1103, ptr %t12
  br label %bb230
bb230:
  %t1104 = load i32, ptr %t20
  store i32 %t1104, ptr %t17
  store i32 1, ptr %t18
  %t1105 = load i32, ptr %t10
  %t1106 = load i32, ptr %t15
  %t1107 = load i32, ptr %t17
  %t1108 = load i32, ptr %t18
  %t1109 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1110 = alloca i32, i32 3
  %t1111 = getelementptr i32, ptr %t1110, i32 0
  store i32 %t1106, ptr %t1111
  %t1112 = getelementptr i32, ptr %t1110, i32 1
  store i32 %t1107, ptr %t1112
  %t1113 = getelementptr i32, ptr %t1110, i32 2
  store i32 %t1108, ptr %t1113
  %t1114 = alloca ptr, i32 3
  %t1115 = getelementptr ptr, ptr %t1114, i32 0
  store ptr %t1111, ptr %t1115
  %t1116 = getelementptr ptr, ptr %t1114, i32 1
  store ptr %t1112, ptr %t1116
  %t1117 = getelementptr ptr, ptr %t1114, i32 2
  store ptr %t1113, ptr %t1117
  %t1118 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1105, ptr %t1109, ptr %t1114, ptr %t1118, i32 3, i32 0)
  br label %L6661
L6661:
  br label %L99999
L99999:
  br label %bb235
bb235:
  %t1119 = load i32, ptr %t10
  %t1120 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1119, ptr %t1120, ptr null, ptr null, i32 0, i32 0)
  br label %bb236
bb236:
  %t1121 = load i32, ptr %t10
  %t1122 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1121, ptr %t1122, ptr null, ptr null, i32 0, i32 0)
  br label %bb237
bb237:
  %t1123 = load i32, ptr %t10
  %t1124 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1123, ptr %t1124, ptr null, ptr null, i32 0, i32 0)
  br label %bb238
bb238:
  %t1125 = load i32, ptr %t10
  %t1126 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1125, ptr %t1126, ptr null, ptr null, i32 0, i32 0)
  br label %bb239
bb239:
  %t1127 = load i32, ptr %t10
  %t1128 = getelementptr [43 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1127, ptr %t1128, ptr null, ptr null, i32 0, i32 0)
  br label %bb240
bb240:
  %t1129 = load i32, ptr %t10
  %t1130 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1129, ptr %t1130, ptr null, ptr null, i32 0, i32 0)
  br label %bb241
bb241:
  %t1131 = load i32, ptr %t10
  %t1132 = load i32, ptr %t12
  %t1133 = getelementptr [40 x i8], ptr @str16, i32 0, i32 0
  %t1134 = alloca i32, i32 1
  %t1135 = getelementptr i32, ptr %t1134, i32 0
  store i32 %t1132, ptr %t1135
  %t1136 = alloca ptr, i32 1
  %t1137 = getelementptr ptr, ptr %t1136, i32 0
  store ptr %t1135, ptr %t1137
  %t1138 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1131, ptr %t1133, ptr %t1136, ptr %t1138, i32 1, i32 0)
  br label %bb242
bb242:
  %t1139 = load i32, ptr %t10
  %t1140 = load i32, ptr %t11
  %t1141 = getelementptr [34 x i8], ptr @str17, i32 0, i32 0
  %t1142 = alloca i32, i32 1
  %t1143 = getelementptr i32, ptr %t1142, i32 0
  store i32 %t1140, ptr %t1143
  %t1144 = alloca ptr, i32 1
  %t1145 = getelementptr ptr, ptr %t1144, i32 0
  store ptr %t1143, ptr %t1145
  %t1146 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1139, ptr %t1141, ptr %t1144, ptr %t1146, i32 1, i32 0)
  br label %bb243
bb243:
  %t1147 = load i32, ptr %t10
  %t1148 = load i32, ptr %t13
  %t1149 = getelementptr [35 x i8], ptr @str18, i32 0, i32 0
  %t1150 = alloca i32, i32 1
  %t1151 = getelementptr i32, ptr %t1150, i32 0
  store i32 %t1148, ptr %t1151
  %t1152 = alloca ptr, i32 1
  %t1153 = getelementptr ptr, ptr %t1152, i32 0
  store ptr %t1151, ptr %t1153
  %t1154 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1147, ptr %t1149, ptr %t1152, ptr %t1154, i32 1, i32 0)
  br label %bb244
bb244:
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
@str8 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM025.f\00", align 1
@str9 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str10 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@str11 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str12 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str13 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str14 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str15 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM025\0A\00", align 1
@str16 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@str17 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@str18 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm025_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @llvm.trap()
declare void @col6forge_stop_report(i32, i32, ptr, i32)
