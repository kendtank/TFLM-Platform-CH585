
obj/ch585_deep_opt/node2_split_accum4_full/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


Disassembly of section .text:

0000deaa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)>:
    deaa:	7129                	addi	sp,sp,-320
    deac:	12912a23          	sw	s1,308(sp)
    deb0:	84aa                	mv	s1,a0
    deb2:	1808                	addi	a0,sp,48
    deb4:	12112e23          	sw	ra,316(sp)
    deb8:	12812c23          	sw	s0,312(sp)
    debc:	13212823          	sw	s2,304(sp)
    dec0:	842e                	mv	s0,a1
    dec2:	13312623          	sw	s3,300(sp)
    dec6:	13412423          	sw	s4,296(sp)
    deca:	13512223          	sw	s5,292(sp)
    dece:	c52fc0ef          	jal	a320 <tflite::micro::Register_CONV_2D()>
    ded2:	9781a603          	lw	a2,-1672(gp) # 20001070 <tflite::micro::kConvInputTensor>
    ded6:	85a2                	mv	a1,s0
    ded8:	8526                	mv	a0,s1
    deda:	c11fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    dede:	9741a603          	lw	a2,-1676(gp) # 2000106c <tflite::micro::kConvWeightsTensor>
    dee2:	892a                	mv	s2,a0
    dee4:	85a2                	mv	a1,s0
    dee6:	8526                	mv	a0,s1
    dee8:	c03fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    deec:	9701a603          	lw	a2,-1680(gp) # 20001068 <tflite::micro::kConvBiasTensor>
    def0:	89aa                	mv	s3,a0
    def2:	85a2                	mv	a1,s0
    def4:	8526                	mv	a0,s1
    def6:	bf5fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    defa:	96c1a603          	lw	a2,-1684(gp) # 20001064 <tflite::micro::kConvOutputTensor>
    defe:	85a2                	mv	a1,s0
    df00:	8a2a                	mv	s4,a0
    df02:	8526                	mv	a0,s1
    df04:	c11fd0ef          	jal	bb14 <tflite::micro::GetEvalOutput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    df08:	00c42a83          	lw	s5,12(s0)
    df0c:	480c                	lw	a1,16(s0)
    df0e:	84aa                	mv	s1,a0
    df10:	8656                	mv	a2,s5
    df12:	01a8                	addi	a0,sp,200
    df14:	8b9f70ef          	jal	57cc <tflite::micro::ConvParamsQuantized(tflite::micro::TfLiteConvParams const&, tflite::micro::OpDataConv const&)>
    df18:	85ca                	mv	a1,s2
    df1a:	08a8                	addi	a0,sp,88
    df1c:	c11fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df20:	85ce                	mv	a1,s3
    df22:	18c8                	addi	a0,sp,116
    df24:	c09fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df28:	85a6                	mv	a1,s1
    df2a:	0908                	addi	a0,sp,144
    df2c:	c01fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df30:	47e6                	lw	a5,88(sp)
    df32:	4711                	li	a4,4
    df34:	4681                	li	a3,0
    df36:	02e78e63          	beq	a5,a4,df72 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc8>
    df3a:	00892783          	lw	a5,8(s2)
    df3e:	4725                	li	a4,9
    df40:	04e78563          	beq	a5,a4,df8a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xe0>
    df44:	656d                	lui	a0,0x1b
    df46:	3dc50513          	addi	a0,a0,988 # 1b3dc <DevDescr+0x2db0>
    df4a:	4589                	li	a1,2
    df4c:	be0fe0ef          	jal	c32c <MicroPrintf(char const*, ...)>
    df50:	4505                	li	a0,1
    df52:	13c12083          	lw	ra,316(sp)
    df56:	13812403          	lw	s0,312(sp)
    df5a:	13412483          	lw	s1,308(sp)
    df5e:	13012903          	lw	s2,304(sp)
    df62:	12c12983          	lw	s3,300(sp)
    df66:	12812a03          	lw	s4,296(sp)
    df6a:	12412a83          	lw	s5,292(sp)
    df6e:	6131                	addi	sp,sp,320
    df70:	8082                	ret
    df72:	5756                	lw	a4,116(sp)
    df74:	fcf713e3          	bne	a4,a5,df3a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x90>
    df78:	46ca                	lw	a3,144(sp)
    df7a:	00892783          	lw	a5,8(s2)
    df7e:	4725                	li	a4,9
    df80:	16f1                	addi	a3,a3,-4
    df82:	0016b693          	seqz	a3,a3
    df86:	fae79fe3          	bne	a5,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df8a:	0089a703          	lw	a4,8(s3)
    df8e:	faf71be3          	bne	a4,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df92:	008a2603          	lw	a2,8(s4)
    df96:	4789                	li	a5,2
    df98:	faf616e3          	bne	a2,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df9c:	449c                	lw	a5,8(s1)
    df9e:	fae793e3          	bne	a5,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfa2:	d2cd                	beqz	a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfa4:	1168                	addi	a0,sp,172
    dfa6:	85d2                	mv	a1,s4
    dfa8:	b85fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    dfac:	563a                	lw	a2,172(sp)
    dfae:	f8c05be3          	blez	a2,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfb2:	117c                	addi	a5,sp,172
    dfb4:	20f64633          	sh2add	a2,a2,a5
    dfb8:	4705                	li	a4,1
    dfba:	43d4                	lw	a3,4(a5)
    dfbc:	0791                	addi	a5,a5,4
    dfbe:	02d70733          	mul	a4,a4,a3
    dfc2:	fef61ce3          	bne	a2,a5,dfba <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x110>
    dfc6:	47e1                	li	a5,24
    dfc8:	f6f71ee3          	bne	a4,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfcc:	46e6                	lw	a3,88(sp)
    dfce:	478d                	li	a5,3
    dfd0:	44d7de63          	bge	a5,a3,e42c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x582>
    dfd4:	5626                	lw	a2,104(sp)
    dfd6:	46b1                	li	a3,12
    dfd8:	f6d616e3          	bne	a2,a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfdc:	46ca                	lw	a3,144(sp)
    dfde:	44d7d763          	bge	a5,a3,e42c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x582>
    dfe2:	578a                	lw	a5,160(sp)
    dfe4:	f6e790e3          	bne	a5,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfe8:	57d6                	lw	a5,116(sp)
    dfea:	44f05163          	blez	a5,e42c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x582>
    dfee:	56e6                	lw	a3,120(sp)
    dff0:	f4e69ae3          	bne	a3,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dff4:	4705                	li	a4,1
    dff6:	42e78b63          	beq	a5,a4,e42c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x582>
    dffa:	56f6                	lw	a3,124(sp)
    dffc:	f4e694e3          	bne	a3,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e000:	4709                	li	a4,2
    e002:	42e78563          	beq	a5,a4,e42c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x582>
    e006:	458a                	lw	a1,128(sp)
    e008:	4705                	li	a4,1
    e00a:	f2e59de3          	bne	a1,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e00e:	470d                	li	a4,3
    e010:	40e78e63          	beq	a5,a4,e42c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x582>
    e014:	471a                	lw	a4,132(sp)
    e016:	47b1                	li	a5,12
    e018:	f2f716e3          	bne	a4,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e01c:	47da                	lw	a5,148(sp)
    e01e:	4776                	lw	a4,92(sp)
    e020:	f2f712e3          	bne	a4,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e024:	46ea                	lw	a3,152(sp)
    e026:	5706                	lw	a4,96(sp)
    e028:	f0d71ee3          	bne	a4,a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e02c:	477a                	lw	a4,156(sp)
    e02e:	5616                	lw	a2,100(sp)
    e030:	f0e61ae3          	bne	a2,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e034:	455e                	lw	a0,212(sp)
    e036:	6641                	lui	a2,0x10
    e038:	0605                	addi	a2,a2,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3d7>
    e03a:	f0c515e3          	bne	a0,a2,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e03e:	0d211603          	lh	a2,210(sp)
    e042:	f0b611e3          	bne	a2,a1,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e046:	0d811583          	lh	a1,216(sp)
    e04a:	eec59de3          	bne	a1,a2,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e04e:	0cc15603          	lhu	a2,204(sp)
    e052:	0ca15583          	lhu	a1,202(sp)
    e056:	13612023          	sw	s6,288(sp)
    e05a:	11712e23          	sw	s7,284(sp)
    e05e:	11812c23          	sw	s8,280(sp)
    e062:	11912a23          	sw	s9,276(sp)
    e066:	11a12823          	sw	s10,272(sp)
    e06a:	11b12623          	sw	s11,268(sp)
    e06e:	8e4d                	or	a2,a2,a1
    e070:	ce11                	beqz	a2,e08c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1e2>
    e072:	12012b03          	lw	s6,288(sp)
    e076:	11c12b83          	lw	s7,284(sp)
    e07a:	11812c03          	lw	s8,280(sp)
    e07e:	11412c83          	lw	s9,276(sp)
    e082:	11012d03          	lw	s10,272(sp)
    e086:	10c12d83          	lw	s11,268(sp)
    e08a:	bd6d                	j	df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e08c:	560e                	lw	a2,224(sp)
    e08e:	f275                	bnez	a2,e072 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1c8>
    e090:	02d787b3          	mul	a5,a5,a3
    e094:	02e787b3          	mul	a5,a5,a4
    e098:	02f04063          	bgtz	a5,e0b8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x20e>
    e09c:	12012b03          	lw	s6,288(sp)
    e0a0:	11c12b83          	lw	s7,284(sp)
    e0a4:	11812c03          	lw	s8,280(sp)
    e0a8:	11412c83          	lw	s9,276(sp)
    e0ac:	11012d03          	lw	s10,272(sp)
    e0b0:	10c12d83          	lw	s11,268(sp)
    e0b4:	4501                	li	a0,0
    e0b6:	bd71                	j	df52 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xa8>
    e0b8:	571e                	lw	a4,228(sp)
    e0ba:	0009a683          	lw	a3,0(s3)
    e0be:	000a2e83          	lw	t4,0(s4)
    e0c2:	c63a                	sw	a4,12(sp)
    e0c4:	574e                	lw	a4,240(sp)
    e0c6:	0004af03          	lw	t5,0(s1)
    e0ca:	00092583          	lw	a1,0(s2)
    e0ce:	c83a                	sw	a4,16(sp)
    e0d0:	575e                	lw	a4,244(sp)
    e0d2:	457e                	lw	a0,220(sp)
    e0d4:	80000cb7          	lui	s9,0x80000
    e0d8:	ca3a                	sw	a4,20(sp)
    e0da:	d03e                	sw	a5,32(sp)
    e0dc:	d276                	sw	t4,36(sp)
    e0de:	d47a                	sw	t5,40(sp)
    e0e0:	d636                	sw	a3,44(sp)
    e0e2:	4801                	li	a6,0
    e0e4:	4e01                	li	t3,0
    e0e6:	57a2                	lw	a5,40(sp)
    e0e8:	5732                	lw	a4,44(sp)
    e0ea:	5b92                	lw	s7,36(sp)
    e0ec:	01078b33          	add	s6,a5,a6
    e0f0:	4601                	li	a2,0
    e0f2:	cc42                	sw	a6,24(sp)
    e0f4:	ce72                	sw	t3,28(sp)
    e0f6:	00158903          	lb	s2,1(a1)
    e0fa:	00358483          	lb	s1,3(a1)
    e0fe:	00170683          	lb	a3,1(a4)
    e102:	00370c03          	lb	s8,3(a4)
    e106:	00558383          	lb	t2,5(a1)
    e10a:	00570d03          	lb	s10,5(a4)
    e10e:	992a                	add	s2,s2,a0
    e110:	94aa                	add	s1,s1,a0
    e112:	029c0c33          	mul	s8,s8,s1
    e116:	93aa                	add	t2,t2,a0
    e118:	00058a03          	lb	s4,0(a1)
    e11c:	00258983          	lb	s3,2(a1)
    e120:	00070783          	lb	a5,0(a4)
    e124:	00270803          	lb	a6,2(a4)
    e128:	00458403          	lb	s0,4(a1)
    e12c:	00470e03          	lb	t3,4(a4)
    e130:	00658283          	lb	t0,6(a1)
    e134:	00670303          	lb	t1,6(a4)
    e138:	032686b3          	mul	a3,a3,s2
    e13c:	9a2a                	add	s4,s4,a0
    e13e:	99aa                	add	s3,s3,a0
    e140:	942a                	add	s0,s0,a0
    e142:	92aa                	add	t0,t0,a0
    e144:	00758f83          	lb	t6,7(a1)
    e148:	00770883          	lb	a7,7(a4)
    e14c:	00858f03          	lb	t5,8(a1)
    e150:	9faa                	add	t6,t6,a0
    e152:	00958e83          	lb	t4,9(a1)
    e156:	027d0d33          	mul	s10,s10,t2
    e15a:	96e2                	add	a3,a3,s8
    e15c:	9f2a                	add	t5,t5,a0
    e15e:	9eaa                	add	t4,t4,a0
    e160:	03380833          	mul	a6,a6,s3
    e164:	96ea                	add	a3,a3,s10
    e166:	034787b3          	mul	a5,a5,s4
    e16a:	028e0c33          	mul	s8,t3,s0
    e16e:	97c2                	add	a5,a5,a6
    e170:	00870803          	lb	a6,8(a4)
    e174:	00a58e03          	lb	t3,10(a1)
    e178:	9e2a                	add	t3,t3,a0
    e17a:	02530d33          	mul	s10,t1,t0
    e17e:	97e2                	add	a5,a5,s8
    e180:	00b58303          	lb	t1,11(a1)
    e184:	00970c03          	lb	s8,9(a4)
    e188:	932a                	add	t1,t1,a0
    e18a:	97ea                	add	a5,a5,s10
    e18c:	03f88d33          	mul	s10,a7,t6
    e190:	00a70883          	lb	a7,10(a4)
    e194:	96ea                	add	a3,a3,s10
    e196:	03e80d33          	mul	s10,a6,t5
    e19a:	00b70803          	lb	a6,11(a4)
    e19e:	97ea                	add	a5,a5,s10
    e1a0:	03dc0d33          	mul	s10,s8,t4
    e1a4:	028aac03          	lw	s8,40(s5)
    e1a8:	9c32                	add	s8,s8,a2
    e1aa:	000c2c03          	lw	s8,0(s8)
    e1ae:	0a0c6db3          	max	s11,s8,zero
    e1b2:	03c888b3          	mul	a7,a7,t3
    e1b6:	96ea                	add	a3,a3,s10
    e1b8:	024aad03          	lw	s10,36(s5)
    e1bc:	9d32                	add	s10,s10,a2
    e1be:	000d2d03          	lw	s10,0(s10)
    e1c2:	02680833          	mul	a6,a6,t1
    e1c6:	97c6                	add	a5,a5,a7
    e1c8:	418008b3          	neg	a7,s8
    e1cc:	0a08e8b3          	max	a7,a7,zero
    e1d0:	96c2                	add	a3,a3,a6
    e1d2:	97b6                	add	a5,a5,a3
    e1d4:	000ba683          	lw	a3,0(s7)
    e1d8:	97b6                	add	a5,a5,a3
    e1da:	01b797b3          	sll	a5,a5,s11
    e1de:	03a79db3          	mulh	s11,a5,s10
    e1e2:	40fd0833          	sub	a6,s10,a5
    e1e6:	019786b3          	add	a3,a5,s9
    e1ea:	00183813          	seqz	a6,a6
    e1ee:	0016b693          	seqz	a3,a3
    e1f2:	00d87833          	and	a6,a6,a3
    e1f6:	03a787b3          	mul	a5,a5,s10
    e1fa:	1e0dc763          	bltz	s11,e3e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x53e>
    e1fe:	400006b7          	lui	a3,0x40000
    e202:	4d01                	li	s10,0
    e204:	1e081863          	bnez	a6,e3f4 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x54a>
    e208:	5805                	li	a6,-31
    e20a:	210c4463          	blt	s8,a6,e412 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x568>
    e20e:	96be                	add	a3,a3,a5
    e210:	00f6b7b3          	sltu	a5,a3,a5
    e214:	9dea                	add	s11,s11,s10
    e216:	97ee                	add	a5,a5,s11
    e218:	41f7dc13          	srai	s8,a5,0x1f
    e21c:	49fc1c13          	bclri	s8,s8,0x1f
    e220:	00dc0833          	add	a6,s8,a3
    e224:	fe088693          	addi	a3,a7,-32
    e228:	01883c33          	sltu	s8,a6,s8
    e22c:	41f6dd13          	srai	s10,a3,0x1f
    e230:	291016b3          	bset	a3,zero,a7
    e234:	9c3e                	add	s8,s8,a5
    e236:	01f85813          	srli	a6,a6,0x1f
    e23a:	01a6f6b3          	and	a3,a3,s10
    e23e:	210c2833          	sh1add	a6,s8,a6
    e242:	16fd                	addi	a3,a3,-1 # 3fffffff <_eusrstack+0x1ffdffff>
    e244:	4016dc13          	srai	s8,a3,0x1
    e248:	01f85793          	srli	a5,a6,0x1f
    e24c:	97e2                	add	a5,a5,s8
    e24e:	00d876b3          	and	a3,a6,a3
    e252:	00d7a6b3          	slt	a3,a5,a3
    e256:	47b2                	lw	a5,12(sp)
    e258:	41185833          	sra	a6,a6,a7
    e25c:	96c2                	add	a3,a3,a6
    e25e:	96be                	add	a3,a3,a5
    e260:	47c2                	lw	a5,16(sp)
    e262:	00c70c03          	lb	s8,12(a4)
    e266:	00e70883          	lb	a7,14(a4)
    e26a:	0af6e6b3          	max	a3,a3,a5
    e26e:	47d2                	lw	a5,20(sp)
    e270:	034c0c33          	mul	s8,s8,s4
    e274:	00f70803          	lb	a6,15(a4)
    e278:	0af6c6b3          	min	a3,a3,a5
    e27c:	00d70a03          	lb	s4,13(a4)
    e280:	01070783          	lb	a5,16(a4)
    e284:	033888b3          	mul	a7,a7,s3
    e288:	01170983          	lb	s3,17(a4)
    e28c:	032a0a33          	mul	s4,s4,s2
    e290:	98e2                	add	a7,a7,s8
    e292:	01370903          	lb	s2,19(a4)
    e296:	01270c03          	lb	s8,18(a4)
    e29a:	02980833          	mul	a6,a6,s1
    e29e:	01470483          	lb	s1,20(a4)
    e2a2:	028787b3          	mul	a5,a5,s0
    e2a6:	01570403          	lb	s0,21(a4)
    e2aa:	9852                	add	a6,a6,s4
    e2ac:	01670a03          	lb	s4,22(a4)
    e2b0:	97c6                	add	a5,a5,a7
    e2b2:	027989b3          	mul	s3,s3,t2
    e2b6:	01770883          	lb	a7,23(a4)
    e2ba:	00db0023          	sb	a3,0(s6)
    e2be:	028aa683          	lw	a3,40(s5)
    e2c2:	004bad03          	lw	s10,4(s7)
    e2c6:	96b2                	add	a3,a3,a2
    e2c8:	42d4                	lw	a3,4(a3)
    e2ca:	025c0c33          	mul	s8,s8,t0
    e2ce:	99c2                	add	s3,s3,a6
    e2d0:	024aa803          	lw	a6,36(s5)
    e2d4:	0a06e2b3          	max	t0,a3,zero
    e2d8:	9832                	add	a6,a6,a2
    e2da:	00482803          	lw	a6,4(a6)
    e2de:	03f90933          	mul	s2,s2,t6
    e2e2:	97e2                	add	a5,a5,s8
    e2e4:	40d00fb3          	neg	t6,a3
    e2e8:	0a0fefb3          	max	t6,t6,zero
    e2ec:	03e484b3          	mul	s1,s1,t5
    e2f0:	99ca                	add	s3,s3,s2
    e2f2:	03d40433          	mul	s0,s0,t4
    e2f6:	97a6                	add	a5,a5,s1
    e2f8:	026888b3          	mul	a7,a7,t1
    e2fc:	944e                	add	s0,s0,s3
    e2fe:	03ca0a33          	mul	s4,s4,t3
    e302:	9446                	add	s0,s0,a7
    e304:	97d2                	add	a5,a5,s4
    e306:	97a2                	add	a5,a5,s0
    e308:	97ea                	add	a5,a5,s10
    e30a:	005797b3          	sll	a5,a5,t0
    e30e:	030798b3          	mulh	a7,a5,a6
    e312:	40f80333          	sub	t1,a6,a5
    e316:	01978e33          	add	t3,a5,s9
    e31a:	00133313          	seqz	t1,t1
    e31e:	001e3e13          	seqz	t3,t3
    e322:	01c37333          	and	t1,t1,t3
    e326:	030787b3          	mul	a5,a5,a6
    e32a:	0808ca63          	bltz	a7,e3be <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x514>
    e32e:	40000837          	lui	a6,0x40000
    e332:	4e01                	li	t3,0
    e334:	08031b63          	bnez	t1,e3ca <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x520>
    e338:	5405                	li	s0,-31
    e33a:	0c86cc63          	blt	a3,s0,e412 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x568>
    e33e:	983e                	add	a6,a6,a5
    e340:	00f837b3          	sltu	a5,a6,a5
    e344:	98f2                	add	a7,a7,t3
    e346:	97c6                	add	a5,a5,a7
    e348:	41f7d693          	srai	a3,a5,0x1f
    e34c:	49f69693          	bclri	a3,a3,0x1f
    e350:	9836                	add	a6,a6,a3
    e352:	00d836b3          	sltu	a3,a6,a3
    e356:	fe0f8893          	addi	a7,t6,-32
    e35a:	41f8d893          	srai	a7,a7,0x1f
    e35e:	96be                	add	a3,a3,a5
    e360:	29f017b3          	bset	a5,zero,t6
    e364:	01f85813          	srli	a6,a6,0x1f
    e368:	0117f7b3          	and	a5,a5,a7
    e36c:	2106a6b3          	sh1add	a3,a3,a6
    e370:	17fd                	addi	a5,a5,-1
    e372:	4017d893          	srai	a7,a5,0x1
    e376:	01f6d813          	srli	a6,a3,0x1f
    e37a:	9846                	add	a6,a6,a7
    e37c:	8ff5                	and	a5,a5,a3
    e37e:	41f6d6b3          	sra	a3,a3,t6
    e382:	00f827b3          	slt	a5,a6,a5
    e386:	97b6                	add	a5,a5,a3
    e388:	46b2                	lw	a3,12(sp)
    e38a:	0621                	addi	a2,a2,8
    e38c:	0761                	addi	a4,a4,24
    e38e:	97b6                	add	a5,a5,a3
    e390:	46c2                	lw	a3,16(sp)
    e392:	0ba1                	addi	s7,s7,8
    e394:	0b09                	addi	s6,s6,2
    e396:	0ad7e7b3          	max	a5,a5,a3
    e39a:	46d2                	lw	a3,20(sp)
    e39c:	0ad7c7b3          	min	a5,a5,a3
    e3a0:	fefb0fa3          	sb	a5,-1(s6)
    e3a4:	06000793          	li	a5,96
    e3a8:	d4f617e3          	bne	a2,a5,e0f6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x24c>
    e3ac:	4e72                	lw	t3,28(sp)
    e3ae:	4862                	lw	a6,24(sp)
    e3b0:	5782                	lw	a5,32(sp)
    e3b2:	0e05                	addi	t3,t3,1
    e3b4:	0861                	addi	a6,a6,24 # 40000018 <_eusrstack+0x1ffe0018>
    e3b6:	05b1                	addi	a1,a1,12
    e3b8:	cfc782e3          	beq	a5,t3,e09c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1f2>
    e3bc:	b32d                	j	e0e6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23c>
    e3be:	c0000837          	lui	a6,0xc0000
    e3c2:	0805                	addi	a6,a6,1 # c0000001 <_eusrstack+0x9ffe0001>
    e3c4:	5e7d                	li	t3,-1
    e3c6:	f60309e3          	beqz	t1,e338 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x48e>
    e3ca:	5785                	li	a5,-31
    e3cc:	04f6c363          	blt	a3,a5,e412 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x568>
    e3d0:	fe0f8693          	addi	a3,t6,-32
    e3d4:	86fd                	srai	a3,a3,0x1f
    e3d6:	29f017b3          	bset	a5,zero,t6
    e3da:	8ff5                	and	a5,a5,a3
    e3dc:	17fd                	addi	a5,a5,-1
    e3de:	4017d813          	srai	a6,a5,0x1
    e3e2:	fffc8693          	addi	a3,s9,-1 # 7fffffff <_eusrstack+0x5ffdffff>
    e3e6:	bf61                	j	e37e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4d4>
    e3e8:	c00006b7          	lui	a3,0xc0000
    e3ec:	0685                	addi	a3,a3,1 # c0000001 <_eusrstack+0x9ffe0001>
    e3ee:	5d7d                	li	s10,-1
    e3f0:	e0080ce3          	beqz	a6,e208 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x35e>
    e3f4:	5785                	li	a5,-31
    e3f6:	00fc4e63          	blt	s8,a5,e412 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x568>
    e3fa:	fe088793          	addi	a5,a7,-32
    e3fe:	87fd                	srai	a5,a5,0x1f
    e400:	291016b3          	bset	a3,zero,a7
    e404:	8efd                	and	a3,a3,a5
    e406:	16fd                	addi	a3,a3,-1
    e408:	4016d793          	srai	a5,a3,0x1
    e40c:	fffc8813          	addi	a6,s9,-1
    e410:	b589                	j	e252 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3a8>
    e412:	66e9                	lui	a3,0x1a
    e414:	6669                	lui	a2,0x1a
    e416:	6569                	lui	a0,0x1a
    e418:	2f468693          	addi	a3,a3,756 # 1a2f4 <DevDescr+0x1cc8>
    e41c:	30460613          	addi	a2,a2,772 # 1a304 <DevDescr+0x1cd8>
    e420:	36450513          	addi	a0,a0,868 # 1a364 <DevDescr+0x1d38>
    e424:	16600593          	li	a1,358
    e428:	3dd080ef          	jal	17004 <__assert_func>
    e42c:	13612023          	sw	s6,288(sp)
    e430:	11712e23          	sw	s7,284(sp)
    e434:	11812c23          	sw	s8,280(sp)
    e438:	11912a23          	sw	s9,276(sp)
    e43c:	11a12823          	sw	s10,272(sp)
    e440:	11b12623          	sw	s11,268(sp)
    e444:	3b3080ef          	jal	16ff6 <abort>
