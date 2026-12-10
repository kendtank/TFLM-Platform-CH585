
obj/ch585_deep_opt/node2_quant_inline/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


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
    deca:	11612023          	sw	s6,256(sp)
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
    df08:	00c42b03          	lw	s6,12(s0)
    df0c:	480c                	lw	a1,16(s0)
    df0e:	84aa                	mv	s1,a0
    df10:	865a                	mv	a2,s6
    df12:	1128                	addi	a0,sp,168
    df14:	8b9f70ef          	jal	57cc <tflite::micro::ConvParamsQuantized(tflite::micro::TfLiteConvParams const&, tflite::micro::OpDataConv const&)>
    df18:	85ca                	mv	a1,s2
    df1a:	1828                	addi	a0,sp,56
    df1c:	c11fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df20:	85ce                	mv	a1,s3
    df22:	08c8                	addi	a0,sp,84
    df24:	c09fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df28:	85a6                	mv	a1,s1
    df2a:	1888                	addi	a0,sp,112
    df2c:	c01fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df30:	57e2                	lw	a5,56(sp)
    df32:	4711                	li	a4,4
    df34:	4681                	li	a3,0
    df36:	02e78e63          	beq	a5,a4,df72 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc8>
    df3a:	00892783          	lw	a5,8(s2)
    df3e:	4725                	li	a4,9
    df40:	04e78563          	beq	a5,a4,df8a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xe0>
    df44:	656d                	lui	a0,0x1b
    df46:	30450513          	addi	a0,a0,772 # 1b304 <DevDescr+0x2dac>
    df4a:	4589                	li	a1,2
    df4c:	be0fe0ef          	jal	c32c <MicroPrintf(char const*, ...)>
    df50:	4505                	li	a0,1
    df52:	11c12083          	lw	ra,284(sp)
    df56:	11812403          	lw	s0,280(sp)
    df5a:	11412483          	lw	s1,276(sp)
    df5e:	11012903          	lw	s2,272(sp)
    df62:	10c12983          	lw	s3,268(sp)
    df66:	10812a03          	lw	s4,264(sp)
    df6a:	10012b03          	lw	s6,256(sp)
    df6e:	6115                	addi	sp,sp,288
    df70:	8082                	ret
    df72:	4756                	lw	a4,84(sp)
    df74:	fcf713e3          	bne	a4,a5,df3a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x90>
    df78:	56c6                	lw	a3,112(sp)
    df7a:	00892783          	lw	a5,8(s2)
    df7e:	4725                	li	a4,9
    df80:	16f1                	addi	a3,a3,-4
    df82:	0016b693          	seqz	a3,a3
    df86:	fae79fe3          	bne	a5,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df8a:	0089a703          	lw	a4,8(s3)
    df8e:	faf71be3          	bne	a4,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df92:	008a2583          	lw	a1,8(s4)
    df96:	4789                	li	a5,2
    df98:	faf596e3          	bne	a1,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    df9c:	449c                	lw	a5,8(s1)
    df9e:	fae793e3          	bne	a5,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfa2:	d2cd                	beqz	a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfa4:	0168                	addi	a0,sp,140
    dfa6:	85d2                	mv	a1,s4
    dfa8:	b85fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    dfac:	473a                	lw	a4,140(sp)
    dfae:	f8e05be3          	blez	a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfb2:	017c                	addi	a5,sp,140
    dfb4:	20f746b3          	sh2add	a3,a4,a5
    dfb8:	4705                	li	a4,1
    dfba:	43d0                	lw	a2,4(a5)
    dfbc:	0791                	addi	a5,a5,4
    dfbe:	02c70733          	mul	a4,a4,a2
    dfc2:	fef69ce3          	bne	a3,a5,dfba <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x110>
    dfc6:	47e1                	li	a5,24
    dfc8:	f6f71ee3          	bne	a4,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfcc:	56e2                	lw	a3,56(sp)
    dfce:	478d                	li	a5,3
    dfd0:	38d7da63          	bge	a5,a3,e364 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ba>
    dfd4:	45a6                	lw	a1,72(sp)
    dfd6:	46b1                	li	a3,12
    dfd8:	f6d596e3          	bne	a1,a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfdc:	56c6                	lw	a3,112(sp)
    dfde:	38d7d363          	bge	a5,a3,e364 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ba>
    dfe2:	478a                	lw	a5,128(sp)
    dfe4:	f6e790e3          	bne	a5,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dfe8:	47d6                	lw	a5,84(sp)
    dfea:	36f05d63          	blez	a5,e364 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ba>
    dfee:	46e6                	lw	a3,88(sp)
    dff0:	f4e69ae3          	bne	a3,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    dff4:	4705                	li	a4,1
    dff6:	36e78763          	beq	a5,a4,e364 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ba>
    dffa:	46f6                	lw	a3,92(sp)
    dffc:	f4e694e3          	bne	a3,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e000:	4709                	li	a4,2
    e002:	36e78163          	beq	a5,a4,e364 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ba>
    e006:	5506                	lw	a0,96(sp)
    e008:	4705                	li	a4,1
    e00a:	f2e51de3          	bne	a0,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e00e:	470d                	li	a4,3
    e010:	34e78a63          	beq	a5,a4,e364 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ba>
    e014:	5716                	lw	a4,100(sp)
    e016:	47b1                	li	a5,12
    e018:	f2f716e3          	bne	a4,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e01c:	55d6                	lw	a1,116(sp)
    e01e:	57f2                	lw	a5,60(sp)
    e020:	f2b792e3          	bne	a5,a1,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e024:	5766                	lw	a4,120(sp)
    e026:	4786                	lw	a5,64(sp)
    e028:	f0e79ee3          	bne	a5,a4,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e02c:	57f6                	lw	a5,124(sp)
    e02e:	4696                	lw	a3,68(sp)
    e030:	f0f69ae3          	bne	a3,a5,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e034:	585a                	lw	a6,180(sp)
    e036:	66c1                	lui	a3,0x10
    e038:	0685                	addi	a3,a3,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4a9>
    e03a:	f0d815e3          	bne	a6,a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e03e:	0b211683          	lh	a3,178(sp)
    e042:	f0a691e3          	bne	a3,a0,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e046:	0b811503          	lh	a0,184(sp)
    e04a:	eed51de3          	bne	a0,a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e04e:	0ac15683          	lhu	a3,172(sp)
    e052:	0aa15503          	lhu	a0,170(sp)
    e056:	8ec9                	or	a3,a3,a0
    e058:	ee0696e3          	bnez	a3,df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e05c:	468e                	lw	a3,192(sp)
    e05e:	11512223          	sw	s5,260(sp)
    e062:	dfde                	sw	s7,252(sp)
    e064:	dde2                	sw	s8,248(sp)
    e066:	dbe6                	sw	s9,244(sp)
    e068:	d9ea                	sw	s10,240(sp)
    e06a:	d7ee                	sw	s11,236(sp)
    e06c:	2e069463          	bnez	a3,e354 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4aa>
    e070:	02e585b3          	mul	a1,a1,a4
    e074:	02f585b3          	mul	a1,a1,a5
    e078:	00b04b63          	bgtz	a1,e08e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1e4>
    e07c:	10412a83          	lw	s5,260(sp)
    e080:	5bfe                	lw	s7,252(sp)
    e082:	5c6e                	lw	s8,248(sp)
    e084:	5cde                	lw	s9,244(sp)
    e086:	5d4e                	lw	s10,240(sp)
    e088:	5dbe                	lw	s11,236(sp)
    e08a:	4501                	li	a0,0
    e08c:	b5d9                	j	df52 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xa8>
    e08e:	000a2683          	lw	a3,0(s4)
    e092:	0004ab83          	lw	s7,0(s1)
    e096:	48de                	lw	a7,212(sp)
    e098:	471e                	lw	a4,196(sp)
    e09a:	454e                	lw	a0,208(sp)
    e09c:	00092903          	lw	s2,0(s2)
    e0a0:	5efa                	lw	t4,188(sp)
    e0a2:	0009ac03          	lw	s8,0(s3)
    e0a6:	c62e                	sw	a1,12(sp)
    e0a8:	8fb6                	mv	t6,a3
    e0aa:	8346                	mv	t1,a7
    e0ac:	80000437          	lui	s0,0x80000
    e0b0:	5485                	li	s1,-31
    e0b2:	06400993          	li	s3,100
    e0b6:	86de                	mv	a3,s7
    e0b8:	4581                	li	a1,0
    e0ba:	88aa                	mv	a7,a0
    e0bc:	4f01                	li	t5,0
    e0be:	883a                	mv	a6,a4
    e0c0:	c47a                	sw	t5,8(sp)
    e0c2:	852e                	mv	a0,a1
    e0c4:	8f1a                	mv	t5,t1
    e0c6:	8bfe                	mv	s7,t6
    e0c8:	8346                	mv	t1,a7
    e0ca:	00cc0a93          	addi	s5,s8,12
    e0ce:	88c2                	mv	a7,a6
    e0d0:	4a11                	li	s4,4
    e0d2:	8862                	mv	a6,s8
    e0d4:	95b6                	add	a1,a1,a3
    e0d6:	877e                	mv	a4,t6
    e0d8:	8e42                	mv	t3,a6
    e0da:	82ca                	mv	t0,s2
    e0dc:	4781                	li	a5,0
    e0de:	4601                	li	a2,0
    e0e0:	c25a                	sw	s6,4(sp)
    e0e2:	00028f83          	lb	t6,0(t0)
    e0e6:	000e0d83          	lb	s11,0(t3)
    e0ea:	00ce0d03          	lb	s10,12(t3)
    e0ee:	00128c83          	lb	s9,1(t0)
    e0f2:	9ff6                	add	t6,t6,t4
    e0f4:	001e0383          	lb	t2,1(t3)
    e0f8:	03fd0d33          	mul	s10,s10,t6
    e0fc:	9cf6                	add	s9,s9,t4
    e0fe:	00228b03          	lb	s6,2(t0)
    e102:	0e11                	addi	t3,t3,4
    e104:	0291                	addi	t0,t0,4
    e106:	9b76                	add	s6,s6,t4
    e108:	03fd8db3          	mul	s11,s11,t6
    e10c:	009e0f83          	lb	t6,9(t3)
    e110:	97ea                	add	a5,a5,s10
    e112:	fff28d03          	lb	s10,-1(t0)
    e116:	9d76                	add	s10,s10,t4
    e118:	039383b3          	mul	t2,t2,s9
    e11c:	9db2                	add	s11,s11,a2
    e11e:	ffee0603          	lb	a2,-2(t3)
    e122:	039f8fb3          	mul	t6,t6,s9
    e126:	93ee                	add	t2,t2,s11
    e128:	00ae0d83          	lb	s11,10(t3)
    e12c:	fffe0c83          	lb	s9,-1(t3)
    e130:	9fbe                	add	t6,t6,a5
    e132:	00be0783          	lb	a5,11(t3)
    e136:	03660633          	mul	a2,a2,s6
    e13a:	036d8db3          	mul	s11,s11,s6
    e13e:	961e                	add	a2,a2,t2
    e140:	03ac8cb3          	mul	s9,s9,s10
    e144:	9fee                	add	t6,t6,s11
    e146:	03a787b3          	mul	a5,a5,s10
    e14a:	9666                	add	a2,a2,s9
    e14c:	97fe                	add	a5,a5,t6
    e14e:	f9ca9ae3          	bne	s5,t3,e0e2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x238>
    e152:	4b12                	lw	s6,4(sp)
    e154:	028b2283          	lw	t0,40(s6)
    e158:	024b2f83          	lw	t6,36(s6)
    e15c:	92d2                	add	t0,t0,s4
    e15e:	ffc2a383          	lw	t2,-4(t0)
    e162:	000ba283          	lw	t0,0(s7)
    e166:	014f8e33          	add	t3,t6,s4
    e16a:	ffce2e03          	lw	t3,-4(t3)
    e16e:	0a03efb3          	max	t6,t2,zero
    e172:	9616                	add	a2,a2,t0
    e174:	01f61633          	sll	a2,a2,t6
    e178:	03c61cb3          	mulh	s9,a2,t3
    e17c:	40ce0fb3          	sub	t6,t3,a2
    e180:	008602b3          	add	t0,a2,s0
    e184:	0012b293          	seqz	t0,t0
    e188:	001fbf93          	seqz	t6,t6
    e18c:	005fffb3          	and	t6,t6,t0
    e190:	407002b3          	neg	t0,t2
    e194:	0a02e2b3          	max	t0,t0,zero
    e198:	03c60633          	mul	a2,a2,t3
    e19c:	160cc963          	bltz	s9,e30e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x464>
    e1a0:	40000e37          	lui	t3,0x40000
    e1a4:	4d01                	li	s10,0
    e1a6:	160f9a63          	bnez	t6,e31a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x470>
    e1aa:	1893c863          	blt	t2,s1,e33a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x490>
    e1ae:	9e32                	add	t3,t3,a2
    e1b0:	00ce3633          	sltu	a2,t3,a2
    e1b4:	9cea                	add	s9,s9,s10
    e1b6:	9666                	add	a2,a2,s9
    e1b8:	41f65f93          	srai	t6,a2,0x1f
    e1bc:	49ff9f93          	bclri	t6,t6,0x1f
    e1c0:	9e7e                	add	t3,t3,t6
    e1c2:	01fe3fb3          	sltu	t6,t3,t6
    e1c6:	fe028393          	addi	t2,t0,-32
    e1ca:	9fb2                	add	t6,t6,a2
    e1cc:	41f3d393          	srai	t2,t2,0x1f
    e1d0:	28501633          	bset	a2,zero,t0
    e1d4:	00767633          	and	a2,a2,t2
    e1d8:	01fe5e13          	srli	t3,t3,0x1f
    e1dc:	21cfae33          	sh1add	t3,t6,t3
    e1e0:	167d                	addi	a2,a2,-1
    e1e2:	40165f93          	srai	t6,a2,0x1
    e1e6:	01fe5393          	srli	t2,t3,0x1f
    e1ea:	9f9e                	add	t6,t6,t2
    e1ec:	00ce7633          	and	a2,t3,a2
    e1f0:	405e5e33          	sra	t3,t3,t0
    e1f4:	00cfa633          	slt	a2,t6,a2
    e1f8:	9672                	add	a2,a2,t3
    e1fa:	9646                	add	a2,a2,a7
    e1fc:	0a666633          	max	a2,a2,t1
    e200:	0be64633          	min	a2,a2,t5
    e204:	00c58023          	sb	a2,0(a1)
    e208:	028b2e03          	lw	t3,40(s6)
    e20c:	024b2603          	lw	a2,36(s6)
    e210:	004ba383          	lw	t2,4(s7)
    e214:	9e52                	add	t3,t3,s4
    e216:	000e2283          	lw	t0,0(t3) # 40000000 <_eusrstack+0x1ffe0000>
    e21a:	9652                	add	a2,a2,s4
    e21c:	00062f83          	lw	t6,0(a2)
    e220:	979e                	add	a5,a5,t2
    e222:	0a02e633          	max	a2,t0,zero
    e226:	00c797b3          	sll	a5,a5,a2
    e22a:	03f793b3          	mulh	t2,a5,t6
    e22e:	40ff8e33          	sub	t3,t6,a5
    e232:	00878633          	add	a2,a5,s0
    e236:	00163613          	seqz	a2,a2
    e23a:	001e3e13          	seqz	t3,t3
    e23e:	00ce7e33          	and	t3,t3,a2
    e242:	40500633          	neg	a2,t0
    e246:	0a066633          	max	a2,a2,zero
    e24a:	03f787b3          	mul	a5,a5,t6
    e24e:	0803ca63          	bltz	t2,e2e2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x438>
    e252:	40000fb7          	lui	t6,0x40000
    e256:	4c81                	li	s9,0
    e258:	080e1b63          	bnez	t3,e2ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x444>
    e25c:	0c92cf63          	blt	t0,s1,e33a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x490>
    e260:	9fbe                	add	t6,t6,a5
    e262:	00ffb7b3          	sltu	a5,t6,a5
    e266:	93e6                	add	t2,t2,s9
    e268:	979e                	add	a5,a5,t2
    e26a:	41f7de13          	srai	t3,a5,0x1f
    e26e:	49fe1e13          	bclri	t3,t3,0x1f
    e272:	9ff2                	add	t6,t6,t3
    e274:	01cfbe33          	sltu	t3,t6,t3
    e278:	fe060293          	addi	t0,a2,-32
    e27c:	41f2d293          	srai	t0,t0,0x1f
    e280:	9e3e                	add	t3,t3,a5
    e282:	28c017b3          	bset	a5,zero,a2
    e286:	01ffdf93          	srli	t6,t6,0x1f
    e28a:	0057f7b3          	and	a5,a5,t0
    e28e:	21fe2e33          	sh1add	t3,t3,t6
    e292:	17fd                	addi	a5,a5,-1
    e294:	4017d293          	srai	t0,a5,0x1
    e298:	01fe5f93          	srli	t6,t3,0x1f
    e29c:	9f96                	add	t6,t6,t0
    e29e:	00fe77b3          	and	a5,t3,a5
    e2a2:	00ffa7b3          	slt	a5,t6,a5
    e2a6:	40ce5e33          	sra	t3,t3,a2
    e2aa:	97f2                	add	a5,a5,t3
    e2ac:	97c6                	add	a5,a5,a7
    e2ae:	0a67e7b3          	max	a5,a5,t1
    e2b2:	0be7c7b3          	min	a5,a5,t5
    e2b6:	00f580a3          	sb	a5,1(a1)
    e2ba:	0a21                	addi	s4,s4,8
    e2bc:	0589                	addi	a1,a1,2
    e2be:	0ba1                	addi	s7,s7,8
    e2c0:	0861                	addi	a6,a6,24
    e2c2:	0ae1                	addi	s5,s5,24
    e2c4:	e13a1ae3          	bne	s4,s3,e0d8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x22e>
    e2c8:	8846                	mv	a6,a7
    e2ca:	889a                	mv	a7,t1
    e2cc:	837a                	mv	t1,t5
    e2ce:	4f22                	lw	t5,8(sp)
    e2d0:	47b2                	lw	a5,12(sp)
    e2d2:	8fba                	mv	t6,a4
    e2d4:	0f05                	addi	t5,t5,1
    e2d6:	01850593          	addi	a1,a0,24
    e2da:	0931                	addi	s2,s2,12
    e2dc:	dbe780e3          	beq	a5,t5,e07c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1d2>
    e2e0:	b3c5                	j	e0c0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x216>
    e2e2:	c0000fb7          	lui	t6,0xc0000
    e2e6:	0f85                	addi	t6,t6,1 # c0000001 <_eusrstack+0x9ffe0001>
    e2e8:	5cfd                	li	s9,-1
    e2ea:	f60e09e3          	beqz	t3,e25c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3b2>
    e2ee:	0492c663          	blt	t0,s1,e33a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x490>
    e2f2:	fe060e13          	addi	t3,a2,-32
    e2f6:	41fe5e13          	srai	t3,t3,0x1f
    e2fa:	28c017b3          	bset	a5,zero,a2
    e2fe:	01c7f7b3          	and	a5,a5,t3
    e302:	17fd                	addi	a5,a5,-1
    e304:	4017df93          	srai	t6,a5,0x1
    e308:	fff40e13          	addi	t3,s0,-1 # 7fffffff <_eusrstack+0x5ffdffff>
    e30c:	bf59                	j	e2a2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3f8>
    e30e:	c0000e37          	lui	t3,0xc0000
    e312:	0e05                	addi	t3,t3,1 # c0000001 <_eusrstack+0x9ffe0001>
    e314:	5d7d                	li	s10,-1
    e316:	e80f8ae3          	beqz	t6,e1aa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x300>
    e31a:	0293c063          	blt	t2,s1,e33a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x490>
    e31e:	fe028e13          	addi	t3,t0,-32
    e322:	41fe5e13          	srai	t3,t3,0x1f
    e326:	28501633          	bset	a2,zero,t0
    e32a:	01c67633          	and	a2,a2,t3
    e32e:	167d                	addi	a2,a2,-1
    e330:	40165f93          	srai	t6,a2,0x1
    e334:	fff40e13          	addi	t3,s0,-1
    e338:	bd65                	j	e1f0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x346>
    e33a:	66e9                	lui	a3,0x1a
    e33c:	6669                	lui	a2,0x1a
    e33e:	6569                	lui	a0,0x1a
    e340:	22068693          	addi	a3,a3,544 # 1a220 <DevDescr+0x1cc8>
    e344:	23060613          	addi	a2,a2,560 # 1a230 <DevDescr+0x1cd8>
    e348:	29050513          	addi	a0,a0,656 # 1a290 <DevDescr+0x1d38>
    e34c:	16600593          	li	a1,358
    e350:	3e3080ef          	jal	16f32 <__assert_func>
    e354:	10412a83          	lw	s5,260(sp)
    e358:	5bfe                	lw	s7,252(sp)
    e35a:	5c6e                	lw	s8,248(sp)
    e35c:	5cde                	lw	s9,244(sp)
    e35e:	5d4e                	lw	s10,240(sp)
    e360:	5dbe                	lw	s11,236(sp)
    e362:	b6cd                	j	df44 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x9a>
    e364:	11512223          	sw	s5,260(sp)
    e368:	dfde                	sw	s7,252(sp)
    e36a:	dde2                	sw	s8,248(sp)
    e36c:	dbe6                	sw	s9,244(sp)
    e36e:	d9ea                	sw	s10,240(sp)
    e370:	d7ee                	sw	s11,236(sp)
    e372:	3b3080ef          	jal	16f24 <abort>
