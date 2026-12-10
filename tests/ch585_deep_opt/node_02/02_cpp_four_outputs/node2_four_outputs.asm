
obj/ch585_deep_opt/node2_four_outputs/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


Disassembly of section .text:

0000deaa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)>:
    deaa:	7169                	addi	sp,sp,-304
    deac:	12912223          	sw	s1,292(sp)
    deb0:	84aa                	mv	s1,a0
    deb2:	1008                	addi	a0,sp,32
    deb4:	12112623          	sw	ra,300(sp)
    deb8:	12812423          	sw	s0,296(sp)
    debc:	13212023          	sw	s2,288(sp)
    dec0:	842e                	mv	s0,a1
    dec2:	11312e23          	sw	s3,284(sp)
    dec6:	11412c23          	sw	s4,280(sp)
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
    df0a:	1928                	addi	a0,sp,184
    df0c:	c632                	sw	a2,12(sp)
    df0e:	8bff70ef          	jal	57cc <tflite::micro::ConvParamsQuantized(tflite::micro::TfLiteConvParams const&, tflite::micro::OpDataConv const&)>
    df12:	85ca                	mv	a1,s2
    df14:	00a8                	addi	a0,sp,72
    df16:	c17fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df1a:	85ce                	mv	a1,s3
    df1c:	10c8                	addi	a0,sp,100
    df1e:	c0ffd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df22:	85a6                	mv	a1,s1
    df24:	0108                	addi	a0,sp,128
    df26:	c07fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df2a:	47a6                	lw	a5,72(sp)
    df2c:	4711                	li	a4,4
    df2e:	4632                	lw	a2,12(sp)
    df30:	4681                	li	a3,0
    df32:	02e78c63          	beq	a5,a4,df6a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc0>
    df36:	00892783          	lw	a5,8(s2)
    df3a:	4725                	li	a4,9
    df3c:	04e78363          	beq	a5,a4,df82 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xd8>
    df40:	656d                	lui	a0,0x1b
    df42:	4d050513          	addi	a0,a0,1232 # 1b4d0 <DevDescr+0x2dac>
    df46:	4589                	li	a1,2
    df48:	be4fe0ef          	jal	c32c <MicroPrintf(char const*, ...)>
    df4c:	12c12083          	lw	ra,300(sp)
    df50:	12812403          	lw	s0,296(sp)
    df54:	12412483          	lw	s1,292(sp)
    df58:	12012903          	lw	s2,288(sp)
    df5c:	11c12983          	lw	s3,284(sp)
    df60:	11812a03          	lw	s4,280(sp)
    df64:	4505                	li	a0,1
    df66:	6155                	addi	sp,sp,304
    df68:	8082                	ret
    df6a:	5716                	lw	a4,100(sp)
    df6c:	fcf715e3          	bne	a4,a5,df36 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x8c>
    df70:	468a                	lw	a3,128(sp)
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
    df9c:	0968                	addi	a0,sp,156
    df9e:	85d2                	mv	a1,s4
    dfa0:	c632                	sw	a2,12(sp)
    dfa2:	b8bfd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    dfa6:	477a                	lw	a4,156(sp)
    dfa8:	f8e05ce3          	blez	a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfac:	4632                	lw	a2,12(sp)
    dfae:	097c                	addi	a5,sp,156
    dfb0:	20f746b3          	sh2add	a3,a4,a5
    dfb4:	4705                	li	a4,1
    dfb6:	43cc                	lw	a1,4(a5)
    dfb8:	0791                	addi	a5,a5,4
    dfba:	02b70733          	mul	a4,a4,a1
    dfbe:	fef69ce3          	bne	a3,a5,dfb6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x10c>
    dfc2:	47e1                	li	a5,24
    dfc4:	f6f71ee3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfc8:	46a6                	lw	a3,72(sp)
    dfca:	478d                	li	a5,3
    dfcc:	54d7dc63          	bge	a5,a3,e524 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x67a>
    dfd0:	45e6                	lw	a1,88(sp)
    dfd2:	46b1                	li	a3,12
    dfd4:	f6d596e3          	bne	a1,a3,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfd8:	468a                	lw	a3,128(sp)
    dfda:	54d7d563          	bge	a5,a3,e524 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x67a>
    dfde:	47ca                	lw	a5,144(sp)
    dfe0:	f6e790e3          	bne	a5,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfe4:	5796                	lw	a5,100(sp)
    dfe6:	52f05f63          	blez	a5,e524 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x67a>
    dfea:	56a6                	lw	a3,104(sp)
    dfec:	f4e69ae3          	bne	a3,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dff0:	4705                	li	a4,1
    dff2:	52e78963          	beq	a5,a4,e524 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x67a>
    dff6:	56b6                	lw	a3,108(sp)
    dff8:	f4e694e3          	bne	a3,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dffc:	4709                	li	a4,2
    dffe:	52e78363          	beq	a5,a4,e524 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x67a>
    e002:	5546                	lw	a0,112(sp)
    e004:	4705                	li	a4,1
    e006:	f2e51de3          	bne	a0,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e00a:	470d                	li	a4,3
    e00c:	50e78c63          	beq	a5,a4,e524 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x67a>
    e010:	5756                	lw	a4,116(sp)
    e012:	47b1                	li	a5,12
    e014:	f2f716e3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e018:	479a                	lw	a5,132(sp)
    e01a:	4736                	lw	a4,76(sp)
    e01c:	f2f712e3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e020:	46aa                	lw	a3,136(sp)
    e022:	4746                	lw	a4,80(sp)
    e024:	f0d71ee3          	bne	a4,a3,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e028:	473a                	lw	a4,140(sp)
    e02a:	45d6                	lw	a1,84(sp)
    e02c:	f0e59ae3          	bne	a1,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e030:	481e                	lw	a6,196(sp)
    e032:	65c1                	lui	a1,0x10
    e034:	0585                	addi	a1,a1,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x2dd>
    e036:	f0b815e3          	bne	a6,a1,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e03a:	0c211583          	lh	a1,194(sp)
    e03e:	f0a591e3          	bne	a1,a0,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e042:	0c811503          	lh	a0,200(sp)
    e046:	eeb51de3          	bne	a0,a1,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e04a:	0bc15583          	lhu	a1,188(sp)
    e04e:	0ba15503          	lhu	a0,186(sp)
    e052:	8dc9                	or	a1,a1,a0
    e054:	ee0596e3          	bnez	a1,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e058:	45ce                	lw	a1,208(sp)
    e05a:	11512a23          	sw	s5,276(sp)
    e05e:	11612823          	sw	s6,272(sp)
    e062:	11712623          	sw	s7,268(sp)
    e066:	11812423          	sw	s8,264(sp)
    e06a:	11912223          	sw	s9,260(sp)
    e06e:	11a12023          	sw	s10,256(sp)
    e072:	dfee                	sw	s11,252(sp)
    e074:	48059a63          	bnez	a1,e508 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x65e>
    e078:	02d787b3          	mul	a5,a5,a3
    e07c:	02e787b3          	mul	a5,a5,a4
    e080:	02f04e63          	bgtz	a5,e0bc <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x212>
    e084:	12c12083          	lw	ra,300(sp)
    e088:	12812403          	lw	s0,296(sp)
    e08c:	11412a83          	lw	s5,276(sp)
    e090:	11012b03          	lw	s6,272(sp)
    e094:	10c12b83          	lw	s7,268(sp)
    e098:	10812c03          	lw	s8,264(sp)
    e09c:	10412c83          	lw	s9,260(sp)
    e0a0:	10012d03          	lw	s10,256(sp)
    e0a4:	5dfe                	lw	s11,252(sp)
    e0a6:	12412483          	lw	s1,292(sp)
    e0aa:	12012903          	lw	s2,288(sp)
    e0ae:	11c12983          	lw	s3,284(sp)
    e0b2:	11812a03          	lw	s4,280(sp)
    e0b6:	4501                	li	a0,0
    e0b8:	6155                	addi	sp,sp,304
    e0ba:	8082                	ret
    e0bc:	000a2e03          	lw	t3,0(s4)
    e0c0:	0004aa83          	lw	s5,0(s1)
    e0c4:	00092b83          	lw	s7,0(s2)
    e0c8:	0009ac03          	lw	s8,0(s3)
    e0cc:	4f3e                	lw	t5,204(sp)
    e0ce:	455e                	lw	a0,212(sp)
    e0d0:	558e                	lw	a1,224(sp)
    e0d2:	569e                	lw	a3,228(sp)
    e0d4:	4b01                	li	s6,0
    e0d6:	c83e                	sw	a5,16(sp)
    e0d8:	80000437          	lui	s0,0x80000
    e0dc:	5485                	li	s1,-31
    e0de:	06c00a13          	li	s4,108
    e0e2:	ca72                	sw	t3,20(sp)
    e0e4:	cc56                	sw	s5,24(sp)
    e0e6:	83e2                	mv	t2,s8
    e0e8:	ce5e                	sw	s7,28(sp)
    e0ea:	4781                	li	a5,0
    e0ec:	82da                	mv	t0,s6
    e0ee:	4762                	lw	a4,24(sp)
    e0f0:	4bd2                	lw	s7,20(sp)
    e0f2:	8dda                	mv	s11,s6
    e0f4:	01670c33          	add	s8,a4,s6
    e0f8:	4772                	lw	a4,28(sp)
    e0fa:	8b3e                	mv	s6,a5
    e0fc:	c616                	sw	t0,12(sp)
    e0fe:	00c38993          	addi	s3,t2,12
    e102:	00f702b3          	add	t0,a4,a5
    e106:	4ab1                	li	s5,12
    e108:	8d1e                	mv	s10,t2
    e10a:	879e                	mv	a5,t2
    e10c:	8c96                	mv	s9,t0
    e10e:	873e                	mv	a4,a5
    e110:	4381                	li	t2,0
    e112:	4901                	li	s2,0
    e114:	4881                	li	a7,0
    e116:	4301                	li	t1,0
    e118:	000c8803          	lb	a6,0(s9)
    e11c:	00c70e03          	lb	t3,12(a4)
    e120:	00070f83          	lb	t6,0(a4)
    e124:	987a                	add	a6,a6,t5
    e126:	030e0e33          	mul	t3,t3,a6
    e12a:	01870e83          	lb	t4,24(a4)
    e12e:	0705                	addi	a4,a4,1
    e130:	0c85                	addi	s9,s9,1
    e132:	98f2                	add	a7,a7,t3
    e134:	02370e03          	lb	t3,35(a4)
    e138:	030f8fb3          	mul	t6,t6,a6
    e13c:	030e8eb3          	mul	t4,t4,a6
    e140:	937e                	add	t1,t1,t6
    e142:	030e0833          	mul	a6,t3,a6
    e146:	9976                	add	s2,s2,t4
    e148:	93c2                	add	t2,t2,a6
    e14a:	fce997e3          	bne	s3,a4,e118 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x26e>
    e14e:	02862803          	lw	a6,40(a2)
    e152:	02462e03          	lw	t3,36(a2)
    e156:	000bae83          	lw	t4,0(s7)
    e15a:	9856                	add	a6,a6,s5
    e15c:	ff482f83          	lw	t6,-12(a6)
    e160:	015e0733          	add	a4,t3,s5
    e164:	ff472803          	lw	a6,-12(a4)
    e168:	0a0fee33          	max	t3,t6,zero
    e16c:	01d30733          	add	a4,t1,t4
    e170:	01c71733          	sll	a4,a4,t3
    e174:	03071cb3          	mulh	s9,a4,a6
    e178:	40e80e33          	sub	t3,a6,a4
    e17c:	00870333          	add	t1,a4,s0
    e180:	001e3e13          	seqz	t3,t3
    e184:	00133313          	seqz	t1,t1
    e188:	41f00eb3          	neg	t4,t6
    e18c:	006e7e33          	and	t3,t3,t1
    e190:	0a0eeeb3          	max	t4,t4,zero
    e194:	03070733          	mul	a4,a4,a6
    e198:	320cc563          	bltz	s9,e4c2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x618>
    e19c:	40000837          	lui	a6,0x40000
    e1a0:	4301                	li	t1,0
    e1a2:	320e1663          	bnez	t3,e4ce <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x624>
    e1a6:	349fc463          	blt	t6,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e1aa:	983a                	add	a6,a6,a4
    e1ac:	00e83733          	sltu	a4,a6,a4
    e1b0:	9c9a                	add	s9,s9,t1
    e1b2:	9766                	add	a4,a4,s9
    e1b4:	41f75313          	srai	t1,a4,0x1f
    e1b8:	49f31313          	bclri	t1,t1,0x1f
    e1bc:	981a                	add	a6,a6,t1
    e1be:	00683333          	sltu	t1,a6,t1
    e1c2:	fe0e8e13          	addi	t3,t4,-32
    e1c6:	933a                	add	t1,t1,a4
    e1c8:	41fe5e13          	srai	t3,t3,0x1f
    e1cc:	29d01733          	bset	a4,zero,t4
    e1d0:	01c77733          	and	a4,a4,t3
    e1d4:	01f85813          	srli	a6,a6,0x1f
    e1d8:	21032833          	sh1add	a6,t1,a6
    e1dc:	177d                	addi	a4,a4,-1
    e1de:	40175313          	srai	t1,a4,0x1
    e1e2:	01f85e13          	srli	t3,a6,0x1f
    e1e6:	9372                	add	t1,t1,t3
    e1e8:	00e87733          	and	a4,a6,a4
    e1ec:	41d85833          	sra	a6,a6,t4
    e1f0:	00e32733          	slt	a4,t1,a4
    e1f4:	9742                	add	a4,a4,a6
    e1f6:	972a                	add	a4,a4,a0
    e1f8:	0ab76733          	max	a4,a4,a1
    e1fc:	0ad74733          	min	a4,a4,a3
    e200:	00ec0023          	sb	a4,0(s8)
    e204:	02862803          	lw	a6,40(a2)
    e208:	02462303          	lw	t1,36(a2)
    e20c:	004bae83          	lw	t4,4(s7)
    e210:	9856                	add	a6,a6,s5
    e212:	ff882e03          	lw	t3,-8(a6) # 3ffffff8 <_eusrstack+0x1ffdfff8>
    e216:	9356                	add	t1,t1,s5
    e218:	ff832703          	lw	a4,-8(t1)
    e21c:	0a0e6833          	max	a6,t3,zero
    e220:	98f6                	add	a7,a7,t4
    e222:	010898b3          	sll	a7,a7,a6
    e226:	02e89eb3          	mulh	t4,a7,a4
    e22a:	41170833          	sub	a6,a4,a7
    e22e:	00888333          	add	t1,a7,s0
    e232:	00133313          	seqz	t1,t1
    e236:	00183813          	seqz	a6,a6
    e23a:	00687833          	and	a6,a6,t1
    e23e:	41c00333          	neg	t1,t3
    e242:	0a036333          	max	t1,t1,zero
    e246:	02e888b3          	mul	a7,a7,a4
    e24a:	240ec763          	bltz	t4,e498 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5ee>
    e24e:	40000737          	lui	a4,0x40000
    e252:	4f81                	li	t6,0
    e254:	24081863          	bnez	a6,e4a4 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5fa>
    e258:	289e4b63          	blt	t3,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e25c:	9746                	add	a4,a4,a7
    e25e:	011738b3          	sltu	a7,a4,a7
    e262:	9efe                	add	t4,t4,t6
    e264:	98f6                	add	a7,a7,t4
    e266:	41f8d813          	srai	a6,a7,0x1f
    e26a:	49f81813          	bclri	a6,a6,0x1f
    e26e:	9742                	add	a4,a4,a6
    e270:	01073833          	sltu	a6,a4,a6
    e274:	fe030e13          	addi	t3,t1,-32
    e278:	9846                	add	a6,a6,a7
    e27a:	41fe5e13          	srai	t3,t3,0x1f
    e27e:	286018b3          	bset	a7,zero,t1
    e282:	01c8f8b3          	and	a7,a7,t3
    e286:	837d                	srli	a4,a4,0x1f
    e288:	20e82733          	sh1add	a4,a6,a4
    e28c:	fff88813          	addi	a6,a7,-1
    e290:	40185e13          	srai	t3,a6,0x1
    e294:	01f75893          	srli	a7,a4,0x1f
    e298:	98f2                	add	a7,a7,t3
    e29a:	01077833          	and	a6,a4,a6
    e29e:	0108a833          	slt	a6,a7,a6
    e2a2:	40675733          	sra	a4,a4,t1
    e2a6:	9742                	add	a4,a4,a6
    e2a8:	972a                	add	a4,a4,a0
    e2aa:	0ab76733          	max	a4,a4,a1
    e2ae:	0ad74733          	min	a4,a4,a3
    e2b2:	00ec00a3          	sb	a4,1(s8)
    e2b6:	02862883          	lw	a7,40(a2)
    e2ba:	02462803          	lw	a6,36(a2)
    e2be:	98d6                	add	a7,a7,s5
    e2c0:	ffc8a303          	lw	t1,-4(a7)
    e2c4:	008ba883          	lw	a7,8(s7)
    e2c8:	01580733          	add	a4,a6,s5
    e2cc:	ffc72703          	lw	a4,-4(a4) # 3ffffffc <_eusrstack+0x1ffdfffc>
    e2d0:	0a036833          	max	a6,t1,zero
    e2d4:	9946                	add	s2,s2,a7
    e2d6:	01091933          	sll	s2,s2,a6
    e2da:	02e91e33          	mulh	t3,s2,a4
    e2de:	41270833          	sub	a6,a4,s2
    e2e2:	008908b3          	add	a7,s2,s0
    e2e6:	0018b893          	seqz	a7,a7
    e2ea:	00183813          	seqz	a6,a6
    e2ee:	01187833          	and	a6,a6,a7
    e2f2:	406008b3          	neg	a7,t1
    e2f6:	0a08e8b3          	max	a7,a7,zero
    e2fa:	02e90933          	mul	s2,s2,a4
    e2fe:	160e4863          	bltz	t3,e46e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5c4>
    e302:	40000737          	lui	a4,0x40000
    e306:	4e81                	li	t4,0
    e308:	16081963          	bnez	a6,e47a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5d0>
    e30c:	1e934163          	blt	t1,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e310:	974a                	add	a4,a4,s2
    e312:	01273933          	sltu	s2,a4,s2
    e316:	9e76                	add	t3,t3,t4
    e318:	9972                	add	s2,s2,t3
    e31a:	41f95813          	srai	a6,s2,0x1f
    e31e:	49f81813          	bclri	a6,a6,0x1f
    e322:	9742                	add	a4,a4,a6
    e324:	fe088313          	addi	t1,a7,-32
    e328:	01073833          	sltu	a6,a4,a6
    e32c:	41f35313          	srai	t1,t1,0x1f
    e330:	29101e33          	bset	t3,zero,a7
    e334:	006e7e33          	and	t3,t3,t1
    e338:	984a                	add	a6,a6,s2
    e33a:	837d                	srli	a4,a4,0x1f
    e33c:	20e82733          	sh1add	a4,a6,a4
    e340:	fffe0813          	addi	a6,t3,-1
    e344:	40185313          	srai	t1,a6,0x1
    e348:	01f75e13          	srli	t3,a4,0x1f
    e34c:	9372                	add	t1,t1,t3
    e34e:	01077833          	and	a6,a4,a6
    e352:	01032833          	slt	a6,t1,a6
    e356:	41175733          	sra	a4,a4,a7
    e35a:	9742                	add	a4,a4,a6
    e35c:	972a                	add	a4,a4,a0
    e35e:	0ab76733          	max	a4,a4,a1
    e362:	0ad74733          	min	a4,a4,a3
    e366:	00ec0123          	sb	a4,2(s8)
    e36a:	02862803          	lw	a6,40(a2)
    e36e:	5258                	lw	a4,36(a2)
    e370:	00cba883          	lw	a7,12(s7)
    e374:	9856                	add	a6,a6,s5
    e376:	00082303          	lw	t1,0(a6)
    e37a:	9756                	add	a4,a4,s5
    e37c:	4318                	lw	a4,0(a4)
    e37e:	0a036833          	max	a6,t1,zero
    e382:	93c6                	add	t2,t2,a7
    e384:	010393b3          	sll	t2,t2,a6
    e388:	02e39e33          	mulh	t3,t2,a4
    e38c:	40770833          	sub	a6,a4,t2
    e390:	008388b3          	add	a7,t2,s0
    e394:	0018b893          	seqz	a7,a7
    e398:	00183813          	seqz	a6,a6
    e39c:	01187833          	and	a6,a6,a7
    e3a0:	406008b3          	neg	a7,t1
    e3a4:	0a08e8b3          	max	a7,a7,zero
    e3a8:	02e383b3          	mul	t2,t2,a4
    e3ac:	080e4b63          	bltz	t3,e442 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x598>
    e3b0:	40000737          	lui	a4,0x40000
    e3b4:	4e81                	li	t4,0
    e3b6:	08081c63          	bnez	a6,e44e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5a4>
    e3ba:	12934a63          	blt	t1,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e3be:	971e                	add	a4,a4,t2
    e3c0:	007733b3          	sltu	t2,a4,t2
    e3c4:	9e76                	add	t3,t3,t4
    e3c6:	93f2                	add	t2,t2,t3
    e3c8:	41f3d313          	srai	t1,t2,0x1f
    e3cc:	49f31313          	bclri	t1,t1,0x1f
    e3d0:	00e30833          	add	a6,t1,a4
    e3d4:	fe088713          	addi	a4,a7,-32
    e3d8:	41f75e13          	srai	t3,a4,0x1f
    e3dc:	00683333          	sltu	t1,a6,t1
    e3e0:	29101733          	bset	a4,zero,a7
    e3e4:	931e                	add	t1,t1,t2
    e3e6:	01c77733          	and	a4,a4,t3
    e3ea:	01f85813          	srli	a6,a6,0x1f
    e3ee:	21032833          	sh1add	a6,t1,a6
    e3f2:	177d                	addi	a4,a4,-1 # 3fffffff <_eusrstack+0x1ffdffff>
    e3f4:	40175e13          	srai	t3,a4,0x1
    e3f8:	01f85313          	srli	t1,a6,0x1f
    e3fc:	9372                	add	t1,t1,t3
    e3fe:	00e87733          	and	a4,a6,a4
    e402:	00e32733          	slt	a4,t1,a4
    e406:	41185833          	sra	a6,a6,a7
    e40a:	9742                	add	a4,a4,a6
    e40c:	972a                	add	a4,a4,a0
    e40e:	0ab76733          	max	a4,a4,a1
    e412:	0ad74733          	min	a4,a4,a3
    e416:	00ec01a3          	sb	a4,3(s8)
    e41a:	0ac1                	addi	s5,s5,16
    e41c:	0c11                	addi	s8,s8,4
    e41e:	0bc1                	addi	s7,s7,16
    e420:	03078793          	addi	a5,a5,48
    e424:	03098993          	addi	s3,s3,48
    e428:	cf4a92e3          	bne	s5,s4,e10c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x262>
    e42c:	42b2                	lw	t0,12(sp)
    e42e:	4742                	lw	a4,16(sp)
    e430:	00cb0793          	addi	a5,s6,12
    e434:	0285                	addi	t0,t0,1
    e436:	83ea                	mv	t2,s10
    e438:	018d8b13          	addi	s6,s11,24
    e43c:	c45704e3          	beq	a4,t0,e084 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1da>
    e440:	b17d                	j	e0ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x244>
    e442:	c0000737          	lui	a4,0xc0000
    e446:	0705                	addi	a4,a4,1 # c0000001 <_eusrstack+0x9ffe0001>
    e448:	5efd                	li	t4,-1
    e44a:	f60808e3          	beqz	a6,e3ba <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x510>
    e44e:	0a934063          	blt	t1,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e452:	fe088813          	addi	a6,a7,-32
    e456:	41f85813          	srai	a6,a6,0x1f
    e45a:	29101733          	bset	a4,zero,a7
    e45e:	01077733          	and	a4,a4,a6
    e462:	177d                	addi	a4,a4,-1
    e464:	40175313          	srai	t1,a4,0x1
    e468:	fff40813          	addi	a6,s0,-1 # 7fffffff <_eusrstack+0x5ffdffff>
    e46c:	bf59                	j	e402 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x558>
    e46e:	c0000737          	lui	a4,0xc0000
    e472:	0705                	addi	a4,a4,1 # c0000001 <_eusrstack+0x9ffe0001>
    e474:	5efd                	li	t4,-1
    e476:	e8080be3          	beqz	a6,e30c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x462>
    e47a:	06934a63          	blt	t1,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e47e:	fe088713          	addi	a4,a7,-32
    e482:	877d                	srai	a4,a4,0x1f
    e484:	29101833          	bset	a6,zero,a7
    e488:	00e87833          	and	a6,a6,a4
    e48c:	187d                	addi	a6,a6,-1
    e48e:	40185313          	srai	t1,a6,0x1
    e492:	fff40713          	addi	a4,s0,-1
    e496:	bd75                	j	e352 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4a8>
    e498:	c0000737          	lui	a4,0xc0000
    e49c:	0705                	addi	a4,a4,1 # c0000001 <_eusrstack+0x9ffe0001>
    e49e:	5ffd                	li	t6,-1
    e4a0:	da080ce3          	beqz	a6,e258 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3ae>
    e4a4:	049e4563          	blt	t3,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e4a8:	fe030713          	addi	a4,t1,-32
    e4ac:	877d                	srai	a4,a4,0x1f
    e4ae:	28601833          	bset	a6,zero,t1
    e4b2:	00e87833          	and	a6,a6,a4
    e4b6:	187d                	addi	a6,a6,-1
    e4b8:	40185893          	srai	a7,a6,0x1
    e4bc:	fff40713          	addi	a4,s0,-1
    e4c0:	bbf9                	j	e29e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3f4>
    e4c2:	c0000837          	lui	a6,0xc0000
    e4c6:	0805                	addi	a6,a6,1 # c0000001 <_eusrstack+0x9ffe0001>
    e4c8:	537d                	li	t1,-1
    e4ca:	cc0e0ee3          	beqz	t3,e1a6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x2fc>
    e4ce:	029fc063          	blt	t6,s1,e4ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x644>
    e4d2:	fe0e8813          	addi	a6,t4,-32
    e4d6:	41f85813          	srai	a6,a6,0x1f
    e4da:	29d01733          	bset	a4,zero,t4
    e4de:	01077733          	and	a4,a4,a6
    e4e2:	177d                	addi	a4,a4,-1
    e4e4:	40175313          	srai	t1,a4,0x1
    e4e8:	fff40813          	addi	a6,s0,-1
    e4ec:	b301                	j	e1ec <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x342>
    e4ee:	66e9                	lui	a3,0x1a
    e4f0:	6669                	lui	a2,0x1a
    e4f2:	6569                	lui	a0,0x1a
    e4f4:	3ec68693          	addi	a3,a3,1004 # 1a3ec <DevDescr+0x1cc8>
    e4f8:	3fc60613          	addi	a2,a2,1020 # 1a3fc <DevDescr+0x1cd8>
    e4fc:	45c50513          	addi	a0,a0,1116 # 1a45c <DevDescr+0x1d38>
    e500:	16600593          	li	a1,358
    e504:	3fb080ef          	jal	170fe <__assert_func>
    e508:	11412a83          	lw	s5,276(sp)
    e50c:	11012b03          	lw	s6,272(sp)
    e510:	10c12b83          	lw	s7,268(sp)
    e514:	10812c03          	lw	s8,264(sp)
    e518:	10412c83          	lw	s9,260(sp)
    e51c:	10012d03          	lw	s10,256(sp)
    e520:	5dfe                	lw	s11,252(sp)
    e522:	bc39                	j	df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e524:	11512a23          	sw	s5,276(sp)
    e528:	11612823          	sw	s6,272(sp)
    e52c:	11712623          	sw	s7,268(sp)
    e530:	11812423          	sw	s8,264(sp)
    e534:	11912223          	sw	s9,260(sp)
    e538:	11a12023          	sw	s10,256(sp)
    e53c:	dfee                	sw	s11,252(sp)
    e53e:	3b3080ef          	jal	170f0 <abort>
