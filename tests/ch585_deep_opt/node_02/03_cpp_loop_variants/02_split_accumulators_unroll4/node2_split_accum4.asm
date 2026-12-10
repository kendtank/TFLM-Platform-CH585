
obj/ch585_deep_opt/node2_split_accum4/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


Disassembly of section .text:

0000deaa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)>:
    deaa:	712d                	addi	sp,sp,-288
    deac:	10912a23          	sw	s1,276(sp)
    deb0:	84aa                	mv	s1,a0
    deb2:	0808                	addi	a0,sp,16
    deb4:	10112e23          	sw	ra,284(sp)
    deb8:	10812c23          	sw	s0,280(sp)
    debc:	11212823          	sw	s2,272(sp)
    dec0:	842e                	mv	s0,a1
    dec2:	11312623          	sw	s3,268(sp)
    dec6:	11412423          	sw	s4,264(sp)
    deca:	c56fc0ef          	jal	a320 <tflite::micro::Register_CONV_2D()>
    dece:	9781a603          	lw	a2,-1672(gp) # 20001070 <tflite::micro::kConvInputTensor>
    ded2:	85a2                	mv	a1,s0
    ded4:	8526                	mv	a0,s1
    ded6:	c15fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    deda:	9741a603          	lw	a2,-1676(gp) # 2000106c <tflite::micro::kConvWeightsTensor>
    dede:	892a                	mv	s2,a0
    dee0:	85a2                	mv	a1,s0
    dee2:	8526                	mv	a0,s1
    dee4:	c07fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    dee8:	9701a603          	lw	a2,-1680(gp) # 20001068 <tflite::micro::kConvBiasTensor>
    deec:	89aa                	mv	s3,a0
    deee:	85a2                	mv	a1,s0
    def0:	8526                	mv	a0,s1
    def2:	bf9fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    def6:	96c1a603          	lw	a2,-1684(gp) # 20001064 <tflite::micro::kConvOutputTensor>
    defa:	85a2                	mv	a1,s0
    defc:	8a2a                	mv	s4,a0
    defe:	8526                	mv	a0,s1
    df00:	c15fd0ef          	jal	bb14 <tflite::micro::GetEvalOutput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    df04:	4450                	lw	a2,12(s0)
    df06:	480c                	lw	a1,16(s0)
    df08:	84aa                	mv	s1,a0
    df0a:	1128                	addi	a0,sp,168
    df0c:	c032                	sw	a2,0(sp)
    df0e:	8bff70ef          	jal	57cc <tflite::micro::ConvParamsQuantized(tflite::micro::TfLiteConvParams const&, tflite::micro::OpDataConv const&)>
    df12:	85ca                	mv	a1,s2
    df14:	1828                	addi	a0,sp,56
    df16:	c17fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df1a:	85ce                	mv	a1,s3
    df1c:	08c8                	addi	a0,sp,84
    df1e:	c0ffd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df22:	85a6                	mv	a1,s1
    df24:	1888                	addi	a0,sp,112
    df26:	c07fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df2a:	57e2                	lw	a5,56(sp)
    df2c:	4711                	li	a4,4
    df2e:	4602                	lw	a2,0(sp)
    df30:	4681                	li	a3,0
    df32:	02e78c63          	beq	a5,a4,df6a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc0>
    df36:	00892783          	lw	a5,8(s2)
    df3a:	4725                	li	a4,9
    df3c:	04e78363          	beq	a5,a4,df82 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xd8>
    df40:	656d                	lui	a0,0x1b
    df42:	31050513          	addi	a0,a0,784 # 1b310 <DevDescr+0x2dac>
    df46:	4589                	li	a1,2
    df48:	be4fe0ef          	jal	c32c <MicroPrintf(char const*, ...)>
    df4c:	11c12083          	lw	ra,284(sp)
    df50:	11812403          	lw	s0,280(sp)
    df54:	11412483          	lw	s1,276(sp)
    df58:	11012903          	lw	s2,272(sp)
    df5c:	10c12983          	lw	s3,268(sp)
    df60:	10812a03          	lw	s4,264(sp)
    df64:	4505                	li	a0,1
    df66:	6115                	addi	sp,sp,288
    df68:	8082                	ret
    df6a:	4756                	lw	a4,84(sp)
    df6c:	fcf715e3          	bne	a4,a5,df36 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x8c>
    df70:	56c6                	lw	a3,112(sp)
    df72:	00892783          	lw	a5,8(s2)
    df76:	4725                	li	a4,9
    df78:	16f1                	addi	a3,a3,-4
    df7a:	0016b693          	seqz	a3,a3
    df7e:	fce791e3          	bne	a5,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    df82:	0089a703          	lw	a4,8(s3)
    df86:	faf71de3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    df8a:	008a2583          	lw	a1,8(s4)
    df8e:	4789                	li	a5,2
    df90:	faf598e3          	bne	a1,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    df94:	449c                	lw	a5,8(s1)
    df96:	fae795e3          	bne	a5,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    df9a:	d2dd                	beqz	a3,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    df9c:	0168                	addi	a0,sp,140
    df9e:	85d2                	mv	a1,s4
    dfa0:	c032                	sw	a2,0(sp)
    dfa2:	b8bfd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    dfa6:	473a                	lw	a4,140(sp)
    dfa8:	f8e05ce3          	blez	a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfac:	4602                	lw	a2,0(sp)
    dfae:	017c                	addi	a5,sp,140
    dfb0:	20f746b3          	sh2add	a3,a4,a5
    dfb4:	4705                	li	a4,1
    dfb6:	43cc                	lw	a1,4(a5)
    dfb8:	0791                	addi	a5,a5,4
    dfba:	02b70733          	mul	a4,a4,a1
    dfbe:	fef69ce3          	bne	a3,a5,dfb6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x10c>
    dfc2:	47e1                	li	a5,24
    dfc4:	f6f71ee3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfc8:	56e2                	lw	a3,56(sp)
    dfca:	478d                	li	a5,3
    dfcc:	3ad7d063          	bge	a5,a3,e36c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4c2>
    dfd0:	45a6                	lw	a1,72(sp)
    dfd2:	46b1                	li	a3,12
    dfd4:	f6d596e3          	bne	a1,a3,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfd8:	56c6                	lw	a3,112(sp)
    dfda:	38d7d963          	bge	a5,a3,e36c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4c2>
    dfde:	478a                	lw	a5,128(sp)
    dfe0:	f6e790e3          	bne	a5,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfe4:	47d6                	lw	a5,84(sp)
    dfe6:	38f05363          	blez	a5,e36c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4c2>
    dfea:	46e6                	lw	a3,88(sp)
    dfec:	f4e69ae3          	bne	a3,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dff0:	4705                	li	a4,1
    dff2:	36e78d63          	beq	a5,a4,e36c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4c2>
    dff6:	46f6                	lw	a3,92(sp)
    dff8:	f4e694e3          	bne	a3,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dffc:	4709                	li	a4,2
    dffe:	36e78763          	beq	a5,a4,e36c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4c2>
    e002:	5506                	lw	a0,96(sp)
    e004:	4705                	li	a4,1
    e006:	f2e51de3          	bne	a0,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e00a:	470d                	li	a4,3
    e00c:	36e78063          	beq	a5,a4,e36c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4c2>
    e010:	5716                	lw	a4,100(sp)
    e012:	47b1                	li	a5,12
    e014:	f2f716e3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e018:	56d6                	lw	a3,116(sp)
    e01a:	57f2                	lw	a5,60(sp)
    e01c:	f2d792e3          	bne	a5,a3,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e020:	5766                	lw	a4,120(sp)
    e022:	4786                	lw	a5,64(sp)
    e024:	f0e79ee3          	bne	a5,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e028:	57f6                	lw	a5,124(sp)
    e02a:	4596                	lw	a1,68(sp)
    e02c:	f0f59ae3          	bne	a1,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e030:	585a                	lw	a6,180(sp)
    e032:	65c1                	lui	a1,0x10
    e034:	0585                	addi	a1,a1,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x49d>
    e036:	f0b815e3          	bne	a6,a1,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e03a:	0b211583          	lh	a1,178(sp)
    e03e:	f0a591e3          	bne	a1,a0,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e042:	0b811503          	lh	a0,184(sp)
    e046:	eeb51de3          	bne	a0,a1,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e04a:	0ac15583          	lhu	a1,172(sp)
    e04e:	0aa15503          	lhu	a0,170(sp)
    e052:	8dc9                	or	a1,a1,a0
    e054:	ee0596e3          	bnez	a1,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e058:	458e                	lw	a1,192(sp)
    e05a:	11512223          	sw	s5,260(sp)
    e05e:	11612023          	sw	s6,256(sp)
    e062:	dfde                	sw	s7,252(sp)
    e064:	dde2                	sw	s8,248(sp)
    e066:	dbe6                	sw	s9,244(sp)
    e068:	d9ea                	sw	s10,240(sp)
    e06a:	d7ee                	sw	s11,236(sp)
    e06c:	2e059663          	bnez	a1,e358 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ae>
    e070:	02e686b3          	mul	a3,a3,a4
    e074:	02f686b3          	mul	a3,a3,a5
    e078:	02d04a63          	bgtz	a3,e0ac <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x202>
    e07c:	11c12083          	lw	ra,284(sp)
    e080:	11812403          	lw	s0,280(sp)
    e084:	10412a83          	lw	s5,260(sp)
    e088:	10012b03          	lw	s6,256(sp)
    e08c:	5bfe                	lw	s7,252(sp)
    e08e:	5c6e                	lw	s8,248(sp)
    e090:	5cde                	lw	s9,244(sp)
    e092:	5d4e                	lw	s10,240(sp)
    e094:	5dbe                	lw	s11,236(sp)
    e096:	11412483          	lw	s1,276(sp)
    e09a:	11012903          	lw	s2,272(sp)
    e09e:	10c12983          	lw	s3,268(sp)
    e0a2:	10812a03          	lw	s4,264(sp)
    e0a6:	4501                	li	a0,0
    e0a8:	6115                	addi	sp,sp,288
    e0aa:	8082                	ret
    e0ac:	0009a583          	lw	a1,0(s3)
    e0b0:	000a2b83          	lw	s7,0(s4)
    e0b4:	0004ac03          	lw	s8,0(s1)
    e0b8:	00092a03          	lw	s4,0(s2)
    e0bc:	5f7a                	lw	t5,188(sp)
    e0be:	491e                	lw	s2,196(sp)
    e0c0:	44ce                	lw	s1,208(sp)
    e0c2:	4ede                	lw	t4,212(sp)
    e0c4:	c236                	sw	a3,4(sp)
    e0c6:	4e01                	li	t3,0
    e0c8:	80000437          	lui	s0,0x80000
    e0cc:	5985                	li	s3,-31
    e0ce:	06400a93          	li	s5,100
    e0d2:	c45e                	sw	s7,8(sp)
    e0d4:	c662                	sw	s8,12(sp)
    e0d6:	88ae                	mv	a7,a1
    e0d8:	4681                	li	a3,0
    e0da:	47b2                	lw	a5,12(sp)
    e0dc:	4c22                	lw	s8,8(sp)
    e0de:	82f2                	mv	t0,t3
    e0e0:	00d78cb3          	add	s9,a5,a3
    e0e4:	8e36                	mv	t3,a3
    e0e6:	00c88b93          	addi	s7,a7,12
    e0ea:	4b11                	li	s6,4
    e0ec:	8dc6                	mv	s11,a7
    e0ee:	86c6                	mv	a3,a7
    e0f0:	85b6                	mv	a1,a3
    e0f2:	8352                	mv	t1,s4
    e0f4:	4781                	li	a5,0
    e0f6:	4381                	li	t2,0
    e0f8:	4501                	li	a0,0
    e0fa:	4701                	li	a4,0
    e0fc:	c032                	sw	a2,0(sp)
    e0fe:	00030603          	lb	a2,0(t1)
    e102:	00058803          	lb	a6,0(a1)
    e106:	00130f83          	lb	t6,1(t1)
    e10a:	967a                	add	a2,a2,t5
    e10c:	02c80833          	mul	a6,a6,a2
    e110:	00c58d03          	lb	s10,12(a1)
    e114:	9ffa                	add	t6,t6,t5
    e116:	00230883          	lb	a7,2(t1)
    e11a:	0591                	addi	a1,a1,4
    e11c:	0311                	addi	t1,t1,4
    e11e:	98fa                	add	a7,a7,t5
    e120:	9742                	add	a4,a4,a6
    e122:	ffd58803          	lb	a6,-3(a1)
    e126:	02cd0d33          	mul	s10,s10,a2
    e12a:	ffe58603          	lb	a2,-2(a1)
    e12e:	03f80833          	mul	a6,a6,t6
    e132:	9d1e                	add	s10,s10,t2
    e134:	982a                	add	a6,a6,a0
    e136:	031603b3          	mul	t2,a2,a7
    e13a:	00958503          	lb	a0,9(a1)
    e13e:	fff30603          	lb	a2,-1(t1)
    e142:	967a                	add	a2,a2,t5
    e144:	03f50533          	mul	a0,a0,t6
    e148:	971e                	add	a4,a4,t2
    e14a:	00a58383          	lb	t2,10(a1)
    e14e:	031383b3          	mul	t2,t2,a7
    e152:	00f508b3          	add	a7,a0,a5
    e156:	fff58503          	lb	a0,-1(a1)
    e15a:	00b58783          	lb	a5,11(a1)
    e15e:	02c50533          	mul	a0,a0,a2
    e162:	93ea                	add	t2,t2,s10
    e164:	02c787b3          	mul	a5,a5,a2
    e168:	9542                	add	a0,a0,a6
    e16a:	97c6                	add	a5,a5,a7
    e16c:	f8bb99e3          	bne	s7,a1,e0fe <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x254>
    e170:	4602                	lw	a2,0(sp)
    e172:	00a705b3          	add	a1,a4,a0
    e176:	000c2883          	lw	a7,0(s8)
    e17a:	02862303          	lw	t1,40(a2)
    e17e:	5258                	lw	a4,36(a2)
    e180:	95c6                	add	a1,a1,a7
    e182:	935a                	add	t1,t1,s6
    e184:	ffc32303          	lw	t1,-4(t1)
    e188:	975a                	add	a4,a4,s6
    e18a:	ffc72d03          	lw	s10,-4(a4)
    e18e:	0a036733          	max	a4,t1,zero
    e192:	00e595b3          	sll	a1,a1,a4
    e196:	03a59fb3          	mulh	t6,a1,s10
    e19a:	40bd0533          	sub	a0,s10,a1
    e19e:	00858733          	add	a4,a1,s0
    e1a2:	00153513          	seqz	a0,a0
    e1a6:	00173713          	seqz	a4,a4
    e1aa:	406008b3          	neg	a7,t1
    e1ae:	8d79                	and	a0,a0,a4
    e1b0:	0a08e8b3          	max	a7,a7,zero
    e1b4:	03a585b3          	mul	a1,a1,s10
    e1b8:	140fcf63          	bltz	t6,e316 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x46c>
    e1bc:	40000737          	lui	a4,0x40000
    e1c0:	4d01                	li	s10,0
    e1c2:	16051063          	bnez	a0,e322 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x478>
    e1c6:	17334c63          	blt	t1,s3,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    e1ca:	972e                	add	a4,a4,a1
    e1cc:	00b735b3          	sltu	a1,a4,a1
    e1d0:	9fea                	add	t6,t6,s10
    e1d2:	95fe                	add	a1,a1,t6
    e1d4:	41f5d513          	srai	a0,a1,0x1f
    e1d8:	49f51513          	bclri	a0,a0,0x1f
    e1dc:	972a                	add	a4,a4,a0
    e1de:	00a73533          	sltu	a0,a4,a0
    e1e2:	fe088313          	addi	t1,a7,-32
    e1e6:	952e                	add	a0,a0,a1
    e1e8:	41f35313          	srai	t1,t1,0x1f
    e1ec:	291015b3          	bset	a1,zero,a7
    e1f0:	0065f5b3          	and	a1,a1,t1
    e1f4:	837d                	srli	a4,a4,0x1f
    e1f6:	20e52733          	sh1add	a4,a0,a4
    e1fa:	15fd                	addi	a1,a1,-1
    e1fc:	4015d313          	srai	t1,a1,0x1
    e200:	01f75513          	srli	a0,a4,0x1f
    e204:	951a                	add	a0,a0,t1
    e206:	8df9                	and	a1,a1,a4
    e208:	00b525b3          	slt	a1,a0,a1
    e20c:	41175733          	sra	a4,a4,a7
    e210:	972e                	add	a4,a4,a1
    e212:	974a                	add	a4,a4,s2
    e214:	0a976733          	max	a4,a4,s1
    e218:	0bd74733          	min	a4,a4,t4
    e21c:	00ec8023          	sb	a4,0(s9)
    e220:	560c                	lw	a1,40(a2)
    e222:	5258                	lw	a4,36(a2)
    e224:	004c2883          	lw	a7,4(s8)
    e228:	95da                	add	a1,a1,s6
    e22a:	4188                	lw	a0,0(a1)
    e22c:	975a                	add	a4,a4,s6
    e22e:	4318                	lw	a4,0(a4)
    e230:	979e                	add	a5,a5,t2
    e232:	97c6                	add	a5,a5,a7
    e234:	0a0565b3          	max	a1,a0,zero
    e238:	00b797b3          	sll	a5,a5,a1
    e23c:	02e798b3          	mulh	a7,a5,a4
    e240:	40f70333          	sub	t1,a4,a5
    e244:	008785b3          	add	a1,a5,s0
    e248:	0015b593          	seqz	a1,a1
    e24c:	00133313          	seqz	t1,t1
    e250:	00b37333          	and	t1,t1,a1
    e254:	40a005b3          	neg	a1,a0
    e258:	0a05e5b3          	max	a1,a1,zero
    e25c:	02e787b3          	mul	a5,a5,a4
    e260:	0808c763          	bltz	a7,e2ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x444>
    e264:	40000fb7          	lui	t6,0x40000
    e268:	4701                	li	a4,0
    e26a:	08031863          	bnez	t1,e2fa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x450>
    e26e:	0d354863          	blt	a0,s3,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    e272:	01f78333          	add	t1,a5,t6
    e276:	98ba                	add	a7,a7,a4
    e278:	00f33533          	sltu	a0,t1,a5
    e27c:	9546                	add	a0,a0,a7
    e27e:	41f55713          	srai	a4,a0,0x1f
    e282:	49f71713          	bclri	a4,a4,0x1f
    e286:	006707b3          	add	a5,a4,t1
    e28a:	00e7b733          	sltu	a4,a5,a4
    e28e:	fe058893          	addi	a7,a1,-32
    e292:	953a                	add	a0,a0,a4
    e294:	41f8d893          	srai	a7,a7,0x1f
    e298:	28b01733          	bset	a4,zero,a1
    e29c:	01177733          	and	a4,a4,a7
    e2a0:	83fd                	srli	a5,a5,0x1f
    e2a2:	20f527b3          	sh1add	a5,a0,a5
    e2a6:	177d                	addi	a4,a4,-1 # 3fffffff <_eusrstack+0x1ffdffff>
    e2a8:	40175513          	srai	a0,a4,0x1
    e2ac:	01f7d893          	srli	a7,a5,0x1f
    e2b0:	9546                	add	a0,a0,a7
    e2b2:	8f7d                	and	a4,a4,a5
    e2b4:	40b7d7b3          	sra	a5,a5,a1
    e2b8:	00e52733          	slt	a4,a0,a4
    e2bc:	97ba                	add	a5,a5,a4
    e2be:	97ca                	add	a5,a5,s2
    e2c0:	0a97e7b3          	max	a5,a5,s1
    e2c4:	0bd7c7b3          	min	a5,a5,t4
    e2c8:	00fc80a3          	sb	a5,1(s9)
    e2cc:	0b21                	addi	s6,s6,8
    e2ce:	0c89                	addi	s9,s9,2
    e2d0:	0c21                	addi	s8,s8,8
    e2d2:	06e1                	addi	a3,a3,24
    e2d4:	0be1                	addi	s7,s7,24
    e2d6:	e15b1de3          	bne	s6,s5,e0f0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x246>
    e2da:	4792                	lw	a5,4(sp)
    e2dc:	018e0693          	addi	a3,t3,24
    e2e0:	00128e13          	addi	t3,t0,1
    e2e4:	88ee                	mv	a7,s11
    e2e6:	0a31                	addi	s4,s4,12
    e2e8:	d9c78ae3          	beq	a5,t3,e07c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1d2>
    e2ec:	b3fd                	j	e0da <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x230>
    e2ee:	c0000fb7          	lui	t6,0xc0000
    e2f2:	0f85                	addi	t6,t6,1 # c0000001 <_eusrstack+0x9ffe0001>
    e2f4:	577d                	li	a4,-1
    e2f6:	f6030ce3          	beqz	t1,e26e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3c4>
    e2fa:	05354263          	blt	a0,s3,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    e2fe:	fe058793          	addi	a5,a1,-32
    e302:	87fd                	srai	a5,a5,0x1f
    e304:	28b01733          	bset	a4,zero,a1
    e308:	8f7d                	and	a4,a4,a5
    e30a:	177d                	addi	a4,a4,-1
    e30c:	40175513          	srai	a0,a4,0x1
    e310:	fff40793          	addi	a5,s0,-1 # 7fffffff <_eusrstack+0x5ffdffff>
    e314:	b745                	j	e2b4 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x40a>
    e316:	c0000737          	lui	a4,0xc0000
    e31a:	0705                	addi	a4,a4,1 # c0000001 <_eusrstack+0x9ffe0001>
    e31c:	5d7d                	li	s10,-1
    e31e:	ea0504e3          	beqz	a0,e1c6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x31c>
    e322:	01334e63          	blt	t1,s3,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    e326:	fe088713          	addi	a4,a7,-32
    e32a:	877d                	srai	a4,a4,0x1f
    e32c:	291015b3          	bset	a1,zero,a7
    e330:	8df9                	and	a1,a1,a4
    e332:	15fd                	addi	a1,a1,-1
    e334:	4015d513          	srai	a0,a1,0x1
    e338:	fff40713          	addi	a4,s0,-1
    e33c:	b5f1                	j	e208 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x35e>
    e33e:	66e9                	lui	a3,0x1a
    e340:	6669                	lui	a2,0x1a
    e342:	6569                	lui	a0,0x1a
    e344:	22c68693          	addi	a3,a3,556 # 1a22c <DevDescr+0x1cc8>
    e348:	23c60613          	addi	a2,a2,572 # 1a23c <DevDescr+0x1cd8>
    e34c:	29c50513          	addi	a0,a0,668 # 1a29c <DevDescr+0x1d38>
    e350:	16600593          	li	a1,358
    e354:	3eb080ef          	jal	16f3e <__assert_func>
    e358:	10412a83          	lw	s5,260(sp)
    e35c:	10012b03          	lw	s6,256(sp)
    e360:	5bfe                	lw	s7,252(sp)
    e362:	5c6e                	lw	s8,248(sp)
    e364:	5cde                	lw	s9,244(sp)
    e366:	5d4e                	lw	s10,240(sp)
    e368:	5dbe                	lw	s11,236(sp)
    e36a:	bed9                	j	df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e36c:	11512223          	sw	s5,260(sp)
    e370:	11612023          	sw	s6,256(sp)
    e374:	dfde                	sw	s7,252(sp)
    e376:	dde2                	sw	s8,248(sp)
    e378:	dbe6                	sw	s9,244(sp)
    e37a:	d9ea                	sw	s10,240(sp)
    e37c:	d7ee                	sw	s11,236(sp)
    e37e:	3b3080ef          	jal	16f30 <abort>
