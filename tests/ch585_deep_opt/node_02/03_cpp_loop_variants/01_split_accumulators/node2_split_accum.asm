
obj/ch585_deep_opt/node2_split_accum/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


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
    df0c:	c232                	sw	a2,4(sp)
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
    df2e:	4612                	lw	a2,4(sp)
    df30:	4681                	li	a3,0
    df32:	02e78c63          	beq	a5,a4,df6a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc0>
    df36:	00892783          	lw	a5,8(s2)
    df3a:	4725                	li	a4,9
    df3c:	04e78363          	beq	a5,a4,df82 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xd8>
    df40:	656d                	lui	a0,0x1b
    df42:	2e050513          	addi	a0,a0,736 # 1b2e0 <DevDescr+0x2da8>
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
    dfa0:	c232                	sw	a2,4(sp)
    dfa2:	b8bfd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    dfa6:	473a                	lw	a4,140(sp)
    dfa8:	f8e05ce3          	blez	a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfac:	4612                	lw	a2,4(sp)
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
    dfcc:	36d7d963          	bge	a5,a3,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    dfd0:	45a6                	lw	a1,72(sp)
    dfd2:	46b1                	li	a3,12
    dfd4:	f6d596e3          	bne	a1,a3,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfd8:	56c6                	lw	a3,112(sp)
    dfda:	36d7d263          	bge	a5,a3,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    dfde:	478a                	lw	a5,128(sp)
    dfe0:	f6e790e3          	bne	a5,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dfe4:	47d6                	lw	a5,84(sp)
    dfe6:	34f05c63          	blez	a5,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    dfea:	46e6                	lw	a3,88(sp)
    dfec:	f4e69ae3          	bne	a3,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dff0:	4705                	li	a4,1
    dff2:	34e78663          	beq	a5,a4,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    dff6:	46f6                	lw	a3,92(sp)
    dff8:	f4e694e3          	bne	a3,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    dffc:	4709                	li	a4,2
    dffe:	34e78063          	beq	a5,a4,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    e002:	5506                	lw	a0,96(sp)
    e004:	4705                	li	a4,1
    e006:	f2e51de3          	bne	a0,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e00a:	470d                	li	a4,3
    e00c:	32e78963          	beq	a5,a4,e33e <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x494>
    e010:	5716                	lw	a4,100(sp)
    e012:	47b1                	li	a5,12
    e014:	f2f716e3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e018:	57d6                	lw	a5,116(sp)
    e01a:	5772                	lw	a4,60(sp)
    e01c:	f2f712e3          	bne	a4,a5,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e020:	56e6                	lw	a3,120(sp)
    e022:	4706                	lw	a4,64(sp)
    e024:	f0d71ee3          	bne	a4,a3,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e028:	5776                	lw	a4,124(sp)
    e02a:	4596                	lw	a1,68(sp)
    e02c:	f0e59ae3          	bne	a1,a4,df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e030:	585a                	lw	a6,180(sp)
    e032:	65c1                	lui	a1,0x10
    e034:	0585                	addi	a1,a1,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4cb>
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
    e06c:	2a059f63          	bnez	a1,e32a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x480>
    e070:	02d787b3          	mul	a5,a5,a3
    e074:	02e787b3          	mul	a5,a5,a4
    e078:	02f04a63          	bgtz	a5,e0ac <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x202>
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
    e0ac:	0009ae03          	lw	t3,0(s3)
    e0b0:	000a2b03          	lw	s6,0(s4)
    e0b4:	4094                	lw	a3,0(s1)
    e0b6:	48de                	lw	a7,212(sp)
    e0b8:	00092a03          	lw	s4,0(s2)
    e0bc:	5efa                	lw	t4,188(sp)
    e0be:	499e                	lw	s3,196(sp)
    e0c0:	494e                	lw	s2,208(sp)
    e0c2:	c43e                	sw	a5,8(sp)
    e0c4:	82f2                	mv	t0,t3
    e0c6:	80000437          	lui	s0,0x80000
    e0ca:	8e46                	mv	t3,a7
    e0cc:	5485                	li	s1,-31
    e0ce:	06400a93          	li	s5,100
    e0d2:	c65a                	sw	s6,12(sp)
    e0d4:	83b6                	mv	t2,a3
    e0d6:	88b2                	mv	a7,a2
    e0d8:	4781                	li	a5,0
    e0da:	4f01                	li	t5,0
    e0dc:	4632                	lw	a2,12(sp)
    e0de:	8dbe                	mv	s11,a5
    e0e0:	c27a                	sw	t5,4(sp)
    e0e2:	00c28b13          	addi	s6,t0,12
    e0e6:	8f72                	mv	t5,t3
    e0e8:	4b91                	li	s7,4
    e0ea:	8c9e                	mv	s9,t2
    e0ec:	8e16                	mv	t3,t0
    e0ee:	8332                	mv	t1,a2
    e0f0:	979e                	add	a5,a5,t2
    e0f2:	8772                	mv	a4,t3
    e0f4:	83d2                	mv	t2,s4
    e0f6:	4501                	li	a0,0
    e0f8:	4601                	li	a2,0
    e0fa:	4f81                	li	t6,0
    e0fc:	4801                	li	a6,0
    e0fe:	00038583          	lb	a1,0(t2)
    e102:	00070c03          	lb	s8,0(a4)
    e106:	00c70d03          	lb	s10,12(a4)
    e10a:	95f6                	add	a1,a1,t4
    e10c:	02bc0c33          	mul	s8,s8,a1
    e110:	00138683          	lb	a3,1(t2)
    e114:	0709                	addi	a4,a4,2
    e116:	0389                	addi	t2,t2,2
    e118:	96f6                	add	a3,a3,t4
    e11a:	02bd0d33          	mul	s10,s10,a1
    e11e:	9862                	add	a6,a6,s8
    e120:	00b70583          	lb	a1,11(a4)
    e124:	fff70c03          	lb	s8,-1(a4)
    e128:	02dc0c33          	mul	s8,s8,a3
    e12c:	966a                	add	a2,a2,s10
    e12e:	02d586b3          	mul	a3,a1,a3
    e132:	9fe2                	add	t6,t6,s8
    e134:	9536                	add	a0,a0,a3
    e136:	fceb14e3          	bne	s6,a4,e0fe <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x254>
    e13a:	01f806b3          	add	a3,a6,t6
    e13e:	0288af83          	lw	t6,40(a7)
    e142:	0248a803          	lw	a6,36(a7)
    e146:	00032583          	lw	a1,0(t1)
    e14a:	9fde                	add	t6,t6,s7
    e14c:	ffcfa383          	lw	t2,-4(t6)
    e150:	01780733          	add	a4,a6,s7
    e154:	ffc72703          	lw	a4,-4(a4)
    e158:	96ae                	add	a3,a3,a1
    e15a:	0a03e5b3          	max	a1,t2,zero
    e15e:	00b696b3          	sll	a3,a3,a1
    e162:	02e69c33          	mulh	s8,a3,a4
    e166:	40d70833          	sub	a6,a4,a3
    e16a:	008685b3          	add	a1,a3,s0
    e16e:	0015b593          	seqz	a1,a1
    e172:	00183813          	seqz	a6,a6
    e176:	00b87833          	and	a6,a6,a1
    e17a:	407005b3          	neg	a1,t2
    e17e:	0a05e5b3          	max	a1,a1,zero
    e182:	02e686b3          	mul	a3,a3,a4
    e186:	160c4163          	bltz	s8,e2e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x43e>
    e18a:	40000737          	lui	a4,0x40000
    e18e:	4f81                	li	t6,0
    e190:	16081263          	bnez	a6,e2f4 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x44a>
    e194:	1693ce63          	blt	t2,s1,e310 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x466>
    e198:	9736                	add	a4,a4,a3
    e19a:	00d736b3          	sltu	a3,a4,a3
    e19e:	9c7e                	add	s8,s8,t6
    e1a0:	96e2                	add	a3,a3,s8
    e1a2:	41f6d813          	srai	a6,a3,0x1f
    e1a6:	49f81813          	bclri	a6,a6,0x1f
    e1aa:	9742                	add	a4,a4,a6
    e1ac:	01073833          	sltu	a6,a4,a6
    e1b0:	fe058f93          	addi	t6,a1,-32
    e1b4:	9836                	add	a6,a6,a3
    e1b6:	41ffdf93          	srai	t6,t6,0x1f
    e1ba:	28b016b3          	bset	a3,zero,a1
    e1be:	01f6f6b3          	and	a3,a3,t6
    e1c2:	837d                	srli	a4,a4,0x1f
    e1c4:	20e82733          	sh1add	a4,a6,a4
    e1c8:	16fd                	addi	a3,a3,-1
    e1ca:	4016df93          	srai	t6,a3,0x1
    e1ce:	01f75813          	srli	a6,a4,0x1f
    e1d2:	987e                	add	a6,a6,t6
    e1d4:	8ef9                	and	a3,a3,a4
    e1d6:	00d826b3          	slt	a3,a6,a3
    e1da:	40b75733          	sra	a4,a4,a1
    e1de:	9736                	add	a4,a4,a3
    e1e0:	974e                	add	a4,a4,s3
    e1e2:	0b276733          	max	a4,a4,s2
    e1e6:	0be74733          	min	a4,a4,t5
    e1ea:	00e78023          	sb	a4,0(a5)
    e1ee:	0288a683          	lw	a3,40(a7)
    e1f2:	0248a703          	lw	a4,36(a7)
    e1f6:	9532                	add	a0,a0,a2
    e1f8:	96de                	add	a3,a3,s7
    e1fa:	00432603          	lw	a2,4(t1)
    e1fe:	4294                	lw	a3,0(a3)
    e200:	975e                	add	a4,a4,s7
    e202:	4318                	lw	a4,0(a4)
    e204:	9532                	add	a0,a0,a2
    e206:	0a06e633          	max	a2,a3,zero
    e20a:	00c51533          	sll	a0,a0,a2
    e20e:	02e515b3          	mulh	a1,a0,a4
    e212:	40a70833          	sub	a6,a4,a0
    e216:	00850633          	add	a2,a0,s0
    e21a:	00163613          	seqz	a2,a2
    e21e:	00183813          	seqz	a6,a6
    e222:	00c87833          	and	a6,a6,a2
    e226:	40d00633          	neg	a2,a3
    e22a:	0a066633          	max	a2,a2,zero
    e22e:	02e50533          	mul	a0,a0,a4
    e232:	0805c763          	bltz	a1,e2c0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x416>
    e236:	40000737          	lui	a4,0x40000
    e23a:	4f81                	li	t6,0
    e23c:	08081863          	bnez	a6,e2cc <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x422>
    e240:	0c96c863          	blt	a3,s1,e310 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x466>
    e244:	972a                	add	a4,a4,a0
    e246:	00a73533          	sltu	a0,a4,a0
    e24a:	95fe                	add	a1,a1,t6
    e24c:	952e                	add	a0,a0,a1
    e24e:	41f55693          	srai	a3,a0,0x1f
    e252:	49f69693          	bclri	a3,a3,0x1f
    e256:	9736                	add	a4,a4,a3
    e258:	00d736b3          	sltu	a3,a4,a3
    e25c:	fe060813          	addi	a6,a2,-32
    e260:	00a685b3          	add	a1,a3,a0
    e264:	41f85813          	srai	a6,a6,0x1f
    e268:	28c016b3          	bset	a3,zero,a2
    e26c:	837d                	srli	a4,a4,0x1f
    e26e:	0106f6b3          	and	a3,a3,a6
    e272:	20e5a733          	sh1add	a4,a1,a4
    e276:	16fd                	addi	a3,a3,-1
    e278:	4016d593          	srai	a1,a3,0x1
    e27c:	01f75513          	srli	a0,a4,0x1f
    e280:	95aa                	add	a1,a1,a0
    e282:	8ef9                	and	a3,a3,a4
    e284:	40c75733          	sra	a4,a4,a2
    e288:	00d5a6b3          	slt	a3,a1,a3
    e28c:	9736                	add	a4,a4,a3
    e28e:	974e                	add	a4,a4,s3
    e290:	0b276733          	max	a4,a4,s2
    e294:	0be74733          	min	a4,a4,t5
    e298:	00e780a3          	sb	a4,1(a5)
    e29c:	0ba1                	addi	s7,s7,8
    e29e:	0789                	addi	a5,a5,2
    e2a0:	0321                	addi	t1,t1,8
    e2a2:	0e61                	addi	t3,t3,24
    e2a4:	0b61                	addi	s6,s6,24
    e2a6:	e55b96e3          	bne	s7,s5,e0f2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x248>
    e2aa:	8e7a                	mv	t3,t5
    e2ac:	4f12                	lw	t5,4(sp)
    e2ae:	4722                	lw	a4,8(sp)
    e2b0:	83e6                	mv	t2,s9
    e2b2:	0f05                	addi	t5,t5,1
    e2b4:	018d8793          	addi	a5,s11,24
    e2b8:	0a31                	addi	s4,s4,12
    e2ba:	dde701e3          	beq	a4,t5,e07c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1d2>
    e2be:	bd39                	j	e0dc <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x232>
    e2c0:	c0000737          	lui	a4,0xc0000
    e2c4:	0705                	addi	a4,a4,1 # c0000001 <_eusrstack+0x9ffe0001>
    e2c6:	5ffd                	li	t6,-1
    e2c8:	f6080ce3          	beqz	a6,e240 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x396>
    e2cc:	0496c263          	blt	a3,s1,e310 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x466>
    e2d0:	fe060713          	addi	a4,a2,-32
    e2d4:	877d                	srai	a4,a4,0x1f
    e2d6:	28c016b3          	bset	a3,zero,a2
    e2da:	8ef9                	and	a3,a3,a4
    e2dc:	16fd                	addi	a3,a3,-1
    e2de:	4016d593          	srai	a1,a3,0x1
    e2e2:	fff40713          	addi	a4,s0,-1 # 7fffffff <_eusrstack+0x5ffdffff>
    e2e6:	bf79                	j	e284 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3da>
    e2e8:	c0000737          	lui	a4,0xc0000
    e2ec:	0705                	addi	a4,a4,1 # c0000001 <_eusrstack+0x9ffe0001>
    e2ee:	5ffd                	li	t6,-1
    e2f0:	ea0802e3          	beqz	a6,e194 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x2ea>
    e2f4:	0093ce63          	blt	t2,s1,e310 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x466>
    e2f8:	fe058713          	addi	a4,a1,-32
    e2fc:	877d                	srai	a4,a4,0x1f
    e2fe:	28b016b3          	bset	a3,zero,a1
    e302:	8ef9                	and	a3,a3,a4
    e304:	16fd                	addi	a3,a3,-1
    e306:	4016d813          	srai	a6,a3,0x1
    e30a:	fff40713          	addi	a4,s0,-1
    e30e:	b5e1                	j	e1d6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x32c>
    e310:	66e9                	lui	a3,0x1a
    e312:	6669                	lui	a2,0x1a
    e314:	6569                	lui	a0,0x1a
    e316:	20068693          	addi	a3,a3,512 # 1a200 <DevDescr+0x1cc8>
    e31a:	21060613          	addi	a2,a2,528 # 1a210 <DevDescr+0x1cd8>
    e31e:	27050513          	addi	a0,a0,624 # 1a270 <DevDescr+0x1d38>
    e322:	16600593          	li	a1,358
    e326:	3eb080ef          	jal	16f10 <__assert_func>
    e32a:	10412a83          	lw	s5,260(sp)
    e32e:	10012b03          	lw	s6,256(sp)
    e332:	5bfe                	lw	s7,252(sp)
    e334:	5c6e                	lw	s8,248(sp)
    e336:	5cde                	lw	s9,244(sp)
    e338:	5d4e                	lw	s10,240(sp)
    e33a:	5dbe                	lw	s11,236(sp)
    e33c:	b111                	j	df40 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x96>
    e33e:	11512223          	sw	s5,260(sp)
    e342:	11612023          	sw	s6,256(sp)
    e346:	dfde                	sw	s7,252(sp)
    e348:	dde2                	sw	s8,248(sp)
    e34a:	dbe6                	sw	s9,244(sp)
    e34c:	d9ea                	sw	s10,240(sp)
    e34e:	d7ee                	sw	s11,236(sp)
    e350:	3b3080ef          	jal	16f02 <abort>
