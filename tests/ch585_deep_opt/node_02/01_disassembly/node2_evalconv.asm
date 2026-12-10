
/home/kend/Guanxin/work/CH58X/WorkSpeace/TFLM-Platform-CH585/obj/ch585_deep_opt/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


Disassembly of section .text:

0000ddf8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)>:
    ddf8:	7169                	addi	sp,sp,-304
    ddfa:	12912223          	sw	s1,292(sp)
    ddfe:	84aa                	mv	s1,a0
    de00:	1008                	addi	a0,sp,32
    de02:	12112623          	sw	ra,300(sp)
    de06:	12812423          	sw	s0,296(sp)
    de0a:	13212023          	sw	s2,288(sp)
    de0e:	842e                	mv	s0,a1
    de10:	11312e23          	sw	s3,284(sp)
    de14:	11412c23          	sw	s4,280(sp)
    de18:	11a12023          	sw	s10,256(sp)
    de1c:	d04fc0ef          	jal	a320 <tflite::micro::Register_CONV_2D()>
    de20:	9781a603          	lw	a2,-1672(gp) # 20001070 <tflite::micro::kConvInputTensor>
    de24:	85a2                	mv	a1,s0
    de26:	8526                	mv	a0,s1
    de28:	cc3fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    de2c:	9741a603          	lw	a2,-1676(gp) # 2000106c <tflite::micro::kConvWeightsTensor>
    de30:	892a                	mv	s2,a0
    de32:	85a2                	mv	a1,s0
    de34:	8526                	mv	a0,s1
    de36:	cb5fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    de3a:	9701a603          	lw	a2,-1680(gp) # 20001068 <tflite::micro::kConvBiasTensor>
    de3e:	89aa                	mv	s3,a0
    de40:	85a2                	mv	a1,s0
    de42:	8526                	mv	a0,s1
    de44:	ca7fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    de48:	96c1a603          	lw	a2,-1684(gp) # 20001064 <tflite::micro::kConvOutputTensor>
    de4c:	85a2                	mv	a1,s0
    de4e:	8a2a                	mv	s4,a0
    de50:	8526                	mv	a0,s1
    de52:	cc3fd0ef          	jal	bb14 <tflite::micro::GetEvalOutput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    de56:	00c42d03          	lw	s10,12(s0)
    de5a:	480c                	lw	a1,16(s0)
    de5c:	84aa                	mv	s1,a0
    de5e:	866a                	mv	a2,s10
    de60:	1928                	addi	a0,sp,184
    de62:	96bf70ef          	jal	57cc <tflite::micro::ConvParamsQuantized(tflite::micro::TfLiteConvParams const&, tflite::micro::OpDataConv const&)>
    de66:	85ca                	mv	a1,s2
    de68:	00a8                	addi	a0,sp,72
    de6a:	cc3fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    de6e:	85ce                	mv	a1,s3
    de70:	10c8                	addi	a0,sp,100
    de72:	cbbfd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    de76:	85a6                	mv	a1,s1
    de78:	0108                	addi	a0,sp,128
    de7a:	cb3fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    de7e:	47a6                	lw	a5,72(sp)
    de80:	4711                	li	a4,4
    de82:	4681                	li	a3,0
    de84:	02e78e63          	beq	a5,a4,dec0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc8>
    de88:	00892783          	lw	a5,8(s2)
    de8c:	4725                	li	a4,9
    de8e:	04e78563          	beq	a5,a4,ded8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xe0>
    de92:	656d                	lui	a0,0x1b
    de94:	06050513          	addi	a0,a0,96 # 1b060 <DevDescr+0x2d2c>
    de98:	4589                	li	a1,2
    de9a:	c92fe0ef          	jal	c32c <MicroPrintf(char const*, ...)>
    de9e:	4505                	li	a0,1
    dea0:	12c12083          	lw	ra,300(sp)
    dea4:	12812403          	lw	s0,296(sp)
    dea8:	12412483          	lw	s1,292(sp)
    deac:	12012903          	lw	s2,288(sp)
    deb0:	11c12983          	lw	s3,284(sp)
    deb4:	11812a03          	lw	s4,280(sp)
    deb8:	10012d03          	lw	s10,256(sp)
    debc:	6155                	addi	sp,sp,304
    debe:	8082                	ret
    dec0:	5716                	lw	a4,100(sp)
    dec2:	fcf713e3          	bne	a4,a5,de88 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x90>
    dec6:	468a                	lw	a3,128(sp)
    dec8:	00892783          	lw	a5,8(s2)
    decc:	4725                	li	a4,9
    dece:	16f1                	addi	a3,a3,-4
    ded0:	0016b693          	seqz	a3,a3
    ded4:	fae79fe3          	bne	a5,a4,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    ded8:	0089a703          	lw	a4,8(s3)
    dedc:	faf71be3          	bne	a4,a5,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dee0:	008a2603          	lw	a2,8(s4)
    dee4:	4789                	li	a5,2
    dee6:	faf616e3          	bne	a2,a5,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    deea:	449c                	lw	a5,8(s1)
    deec:	fae793e3          	bne	a5,a4,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    def0:	d2cd                	beqz	a3,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    def2:	0968                	addi	a0,sp,156
    def4:	85d2                	mv	a1,s4
    def6:	c37fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    defa:	477a                	lw	a4,156(sp)
    defc:	f8e05be3          	blez	a4,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df00:	097c                	addi	a5,sp,156
    df02:	20f746b3          	sh2add	a3,a4,a5
    df06:	4705                	li	a4,1
    df08:	43d0                	lw	a2,4(a5)
    df0a:	0791                	addi	a5,a5,4
    df0c:	02c70733          	mul	a4,a4,a2
    df10:	fef69ce3          	bne	a3,a5,df08 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x110>
    df14:	47e1                	li	a5,24
    df16:	f6f71ee3          	bne	a4,a5,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df1a:	46a6                	lw	a3,72(sp)
    df1c:	478d                	li	a5,3
    df1e:	20d7dc63          	bge	a5,a3,e136 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x33e>
    df22:	4666                	lw	a2,88(sp)
    df24:	46b1                	li	a3,12
    df26:	f6d616e3          	bne	a2,a3,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df2a:	468a                	lw	a3,128(sp)
    df2c:	20d7d563          	bge	a5,a3,e136 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x33e>
    df30:	47ca                	lw	a5,144(sp)
    df32:	f6e790e3          	bne	a5,a4,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df36:	5796                	lw	a5,100(sp)
    df38:	1ef05f63          	blez	a5,e136 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x33e>
    df3c:	56a6                	lw	a3,104(sp)
    df3e:	f4e69ae3          	bne	a3,a4,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df42:	4705                	li	a4,1
    df44:	1ee78963          	beq	a5,a4,e136 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x33e>
    df48:	56b6                	lw	a3,108(sp)
    df4a:	f4e694e3          	bne	a3,a4,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df4e:	4709                	li	a4,2
    df50:	1ee78363          	beq	a5,a4,e136 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x33e>
    df54:	5646                	lw	a2,112(sp)
    df56:	4705                	li	a4,1
    df58:	f2e61de3          	bne	a2,a4,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df5c:	470d                	li	a4,3
    df5e:	1ce78c63          	beq	a5,a4,e136 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x33e>
    df62:	5756                	lw	a4,116(sp)
    df64:	47b1                	li	a5,12
    df66:	f2f716e3          	bne	a4,a5,de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df6a:	11512a23          	sw	s5,276(sp)
    df6e:	47b6                	lw	a5,76(sp)
    df70:	4a9a                	lw	s5,132(sp)
    df72:	01578563          	beq	a5,s5,df7c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x184>
    df76:	11412a83          	lw	s5,276(sp)
    df7a:	bf21                	j	de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df7c:	472a                	lw	a4,136(sp)
    df7e:	47c6                	lw	a5,80(sp)
    df80:	fee79be3          	bne	a5,a4,df76 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x17e>
    df84:	47ba                	lw	a5,140(sp)
    df86:	46d6                	lw	a3,84(sp)
    df88:	fef697e3          	bne	a3,a5,df76 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x17e>
    df8c:	459e                	lw	a1,196(sp)
    df8e:	66c1                	lui	a3,0x10
    df90:	0685                	addi	a3,a3,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x6cf>
    df92:	fed592e3          	bne	a1,a3,df76 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x17e>
    df96:	0c211683          	lh	a3,194(sp)
    df9a:	fcc69ee3          	bne	a3,a2,df76 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x17e>
    df9e:	0c811603          	lh	a2,200(sp)
    dfa2:	fcd61ae3          	bne	a2,a3,df76 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x17e>
    dfa6:	0bc15683          	lhu	a3,188(sp)
    dfaa:	0ba15603          	lhu	a2,186(sp)
    dfae:	8ed1                	or	a3,a3,a2
    dfb0:	f2f9                	bnez	a3,df76 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x17e>
    dfb2:	46ce                	lw	a3,208(sp)
    dfb4:	11612823          	sw	s6,272(sp)
    dfb8:	11712623          	sw	s7,268(sp)
    dfbc:	11812423          	sw	s8,264(sp)
    dfc0:	11912223          	sw	s9,260(sp)
    dfc4:	dfee                	sw	s11,252(sp)
    dfc6:	14069c63          	bnez	a3,e11e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x326>
    dfca:	02ea8ab3          	mul	s5,s5,a4
    dfce:	02fa87b3          	mul	a5,s5,a5
    dfd2:	c43e                	sw	a5,8(sp)
    dfd4:	00f04f63          	bgtz	a5,dff2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1fa>
    dfd8:	11412a83          	lw	s5,276(sp)
    dfdc:	11012b03          	lw	s6,272(sp)
    dfe0:	10c12b83          	lw	s7,268(sp)
    dfe4:	10812c03          	lw	s8,264(sp)
    dfe8:	10412c83          	lw	s9,260(sp)
    dfec:	5dfe                	lw	s11,252(sp)
    dfee:	4501                	li	a0,0
    dff0:	bd45                	j	dea0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xa8>
    dff2:	0009a783          	lw	a5,0(s3)
    dff6:	4bbe                	lw	s7,204(sp)
    dff8:	00092983          	lw	s3,0(s2)
    dffc:	ce3e                	sw	a5,28(sp)
    dffe:	000a2783          	lw	a5,0(s4)
    e002:	495e                	lw	s2,212(sp)
    e004:	541e                	lw	s0,228(sp)
    e006:	ca3e                	sw	a5,20(sp)
    e008:	409c                	lw	a5,0(s1)
    e00a:	548e                	lw	s1,224(sp)
    e00c:	c602                	sw	zero,12(sp)
    e00e:	cc3e                	sw	a5,24(sp)
    e010:	c802                	sw	zero,16(sp)
    e012:	06400a13          	li	s4,100
    e016:	47e2                	lw	a5,24(sp)
    e018:	4732                	lw	a4,12(sp)
    e01a:	4ad2                	lw	s5,20(sp)
    e01c:	4c11                	li	s8,4
    e01e:	00e78db3          	add	s11,a5,a4
    e022:	47f2                	lw	a5,28(sp)
    e024:	00c78c93          	addi	s9,a5,12
    e028:	ff4c8793          	addi	a5,s9,-12
    e02c:	864e                	mv	a2,s3
    e02e:	4b01                	li	s6,0
    e030:	4701                	li	a4,0
    e032:	00060683          	lb	a3,0(a2)
    e036:	00078e03          	lb	t3,0(a5)
    e03a:	00160303          	lb	t1,1(a2)
    e03e:	00178583          	lb	a1,1(a5)
    e042:	96de                	add	a3,a3,s7
    e044:	00c78503          	lb	a0,12(a5)
    e048:	935e                	add	t1,t1,s7
    e04a:	02de0e33          	mul	t3,t3,a3
    e04e:	00260883          	lb	a7,2(a2)
    e052:	00360e83          	lb	t4,3(a2)
    e056:	0791                	addi	a5,a5,4
    e058:	98de                	add	a7,a7,s7
    e05a:	9ede                	add	t4,t4,s7
    e05c:	0611                	addi	a2,a2,4
    e05e:	026585b3          	mul	a1,a1,t1
    e062:	9e3a                	add	t3,t3,a4
    e064:	ffe78703          	lb	a4,-2(a5)
    e068:	02d50533          	mul	a0,a0,a3
    e06c:	00978683          	lb	a3,9(a5)
    e070:	95f2                	add	a1,a1,t3
    e072:	00a78e03          	lb	t3,10(a5)
    e076:	026686b3          	mul	a3,a3,t1
    e07a:	955a                	add	a0,a0,s6
    e07c:	fff78303          	lb	t1,-1(a5)
    e080:	00b78b03          	lb	s6,11(a5)
    e084:	03170733          	mul	a4,a4,a7
    e088:	96aa                	add	a3,a3,a0
    e08a:	031e0e33          	mul	t3,t3,a7
    e08e:	972e                	add	a4,a4,a1
    e090:	03d30333          	mul	t1,t1,t4
    e094:	96f2                	add	a3,a3,t3
    e096:	03db0b33          	mul	s6,s6,t4
    e09a:	971a                	add	a4,a4,t1
    e09c:	9b36                	add	s6,s6,a3
    e09e:	f8fc9ae3          	bne	s9,a5,e032 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23a>
    e0a2:	028d2683          	lw	a3,40(s10)
    e0a6:	024d2783          	lw	a5,36(s10)
    e0aa:	000aa503          	lw	a0,0(s5)
    e0ae:	96e2                	add	a3,a3,s8
    e0b0:	97e2                	add	a5,a5,s8
    e0b2:	ffc6a603          	lw	a2,-4(a3)
    e0b6:	ffc7a583          	lw	a1,-4(a5)
    e0ba:	953a                	add	a0,a0,a4
    e0bc:	0aa1                	addi	s5,s5,8
    e0be:	b42f70ef          	jal	5400 <tflite::micro::MultiplyByQuantizedMultiplier(long, long, int)>
    e0c2:	012507b3          	add	a5,a0,s2
    e0c6:	0a97e7b3          	max	a5,a5,s1
    e0ca:	0a87c7b3          	min	a5,a5,s0
    e0ce:	00fd8023          	sb	a5,0(s11)
    e0d2:	028d2703          	lw	a4,40(s10)
    e0d6:	024d2783          	lw	a5,36(s10)
    e0da:	ffcaa503          	lw	a0,-4(s5)
    e0de:	9762                	add	a4,a4,s8
    e0e0:	97e2                	add	a5,a5,s8
    e0e2:	438c                	lw	a1,0(a5)
    e0e4:	4310                	lw	a2,0(a4)
    e0e6:	955a                	add	a0,a0,s6
    e0e8:	0c21                	addi	s8,s8,8
    e0ea:	b16f70ef          	jal	5400 <tflite::micro::MultiplyByQuantizedMultiplier(long, long, int)>
    e0ee:	012507b3          	add	a5,a0,s2
    e0f2:	0a97e7b3          	max	a5,a5,s1
    e0f6:	0a87c7b3          	min	a5,a5,s0
    e0fa:	00fd80a3          	sb	a5,1(s11)
    e0fe:	0ce1                	addi	s9,s9,24
    e100:	0d89                	addi	s11,s11,2
    e102:	f34c13e3          	bne	s8,s4,e028 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x230>
    e106:	47c2                	lw	a5,16(sp)
    e108:	09b1                	addi	s3,s3,12
    e10a:	0785                	addi	a5,a5,1
    e10c:	c83e                	sw	a5,16(sp)
    e10e:	47b2                	lw	a5,12(sp)
    e110:	4742                	lw	a4,16(sp)
    e112:	07e1                	addi	a5,a5,24
    e114:	c63e                	sw	a5,12(sp)
    e116:	47a2                	lw	a5,8(sp)
    e118:	ece780e3          	beq	a5,a4,dfd8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1e0>
    e11c:	bded                	j	e016 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x21e>
    e11e:	11412a83          	lw	s5,276(sp)
    e122:	11012b03          	lw	s6,272(sp)
    e126:	10c12b83          	lw	s7,268(sp)
    e12a:	10812c03          	lw	s8,264(sp)
    e12e:	10412c83          	lw	s9,260(sp)
    e132:	5dfe                	lw	s11,252(sp)
    e134:	bbb9                	j	de92 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e136:	11512a23          	sw	s5,276(sp)
    e13a:	11612823          	sw	s6,272(sp)
    e13e:	11712623          	sw	s7,268(sp)
    e142:	11812423          	sw	s8,264(sp)
    e146:	11912223          	sw	s9,260(sp)
    e14a:	dfee                	sw	s11,252(sp)
    e14c:	3b3080ef          	jal	16cfe <abort>
