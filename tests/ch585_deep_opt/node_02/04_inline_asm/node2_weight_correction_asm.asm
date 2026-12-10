
obj/ch585_deep_opt/node2_weight_correction_asm/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


Disassembly of section .text:

0000deaa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)>:
    deaa:	714d                	addi	sp,sp,-336
    deac:	14812423          	sw	s0,328(sp)
    deb0:	842a                	mv	s0,a0
    deb2:	850a                	mv	a0,sp
    deb4:	14112623          	sw	ra,332(sp)
    deb8:	14912223          	sw	s1,324(sp)
    debc:	15212023          	sw	s2,320(sp)
    dec0:	84ae                	mv	s1,a1
    dec2:	13312e23          	sw	s3,316(sp)
    dec6:	13412c23          	sw	s4,312(sp)
    deca:	13512a23          	sw	s5,308(sp)
    dece:	c52fc0ef          	jal	a320 <tflite::micro::Register_CONV_2D()>
    ded2:	9781a603          	lw	a2,-1672(gp) # 20001070 <tflite::micro::kConvInputTensor>
    ded6:	85a6                	mv	a1,s1
    ded8:	8522                	mv	a0,s0
    deda:	c11fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    dede:	9741a603          	lw	a2,-1676(gp) # 2000106c <tflite::micro::kConvWeightsTensor>
    dee2:	892a                	mv	s2,a0
    dee4:	85a6                	mv	a1,s1
    dee6:	8522                	mv	a0,s0
    dee8:	c03fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    deec:	9701a603          	lw	a2,-1680(gp) # 20001068 <tflite::micro::kConvBiasTensor>
    def0:	8a2a                	mv	s4,a0
    def2:	85a6                	mv	a1,s1
    def4:	8522                	mv	a0,s0
    def6:	bf5fd0ef          	jal	baea <tflite::micro::GetEvalInput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    defa:	96c1a603          	lw	a2,-1684(gp) # 20001064 <tflite::micro::kConvOutputTensor>
    defe:	85a6                	mv	a1,s1
    df00:	8aaa                	mv	s5,a0
    df02:	8522                	mv	a0,s0
    df04:	c11fd0ef          	jal	bb14 <tflite::micro::GetEvalOutput(tflite::micro::TfLiteContext const*, tflite::micro::TfLiteNode const*, int)>
    df08:	44c0                	lw	s0,12(s1)
    df0a:	488c                	lw	a1,16(s1)
    df0c:	89aa                	mv	s3,a0
    df0e:	8622                	mv	a2,s0
    df10:	18a8                	addi	a0,sp,120
    df12:	8bbf70ef          	jal	57cc <tflite::micro::ConvParamsQuantized(tflite::micro::TfLiteConvParams const&, tflite::micro::OpDataConv const&)>
    df16:	85ca                	mv	a1,s2
    df18:	1048                	addi	a0,sp,36
    df1a:	c13fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df1e:	85d2                	mv	a1,s4
    df20:	0088                	addi	a0,sp,64
    df22:	c0bfd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df26:	85ce                	mv	a1,s3
    df28:	08e8                	addi	a0,sp,92
    df2a:	c03fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df2e:	5712                	lw	a4,36(sp)
    df30:	4691                	li	a3,4
    df32:	4781                	li	a5,0
    df34:	02d70e63          	beq	a4,a3,df70 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc6>
    df38:	00892703          	lw	a4,8(s2)
    df3c:	46a5                	li	a3,9
    df3e:	04d70563          	beq	a4,a3,df88 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xde>
    df42:	656d                	lui	a0,0x1b
    df44:	3e850513          	addi	a0,a0,1000 # 1b3e8 <DevDescr+0x2db4>
    df48:	4589                	li	a1,2
    df4a:	be2fe0ef          	jal	c32c <MicroPrintf(char const*, ...)>
    df4e:	4505                	li	a0,1
    df50:	14c12083          	lw	ra,332(sp)
    df54:	14812403          	lw	s0,328(sp)
    df58:	14412483          	lw	s1,324(sp)
    df5c:	14012903          	lw	s2,320(sp)
    df60:	13c12983          	lw	s3,316(sp)
    df64:	13812a03          	lw	s4,312(sp)
    df68:	13412a83          	lw	s5,308(sp)
    df6c:	6171                	addi	sp,sp,336
    df6e:	8082                	ret
    df70:	4686                	lw	a3,64(sp)
    df72:	fce693e3          	bne	a3,a4,df38 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x8e>
    df76:	47f6                	lw	a5,92(sp)
    df78:	00892703          	lw	a4,8(s2)
    df7c:	46a5                	li	a3,9
    df7e:	17f1                	addi	a5,a5,-4
    df80:	0017b793          	seqz	a5,a5
    df84:	fad71fe3          	bne	a4,a3,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    df88:	008a2683          	lw	a3,8(s4)
    df8c:	fae69be3          	bne	a3,a4,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    df90:	008aa603          	lw	a2,8(s5)
    df94:	4709                	li	a4,2
    df96:	fae616e3          	bne	a2,a4,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    df9a:	0089a703          	lw	a4,8(s3)
    df9e:	fad712e3          	bne	a4,a3,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    dfa2:	d3c5                	beqz	a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    dfa4:	1908                	addi	a0,sp,176
    dfa6:	85d6                	mv	a1,s5
    dfa8:	b85fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    dfac:	57ca                	lw	a5,176(sp)
    dfae:	f8f05ae3          	blez	a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    dfb2:	1908                	addi	a0,sp,176
    dfb4:	20a7c6b3          	sh2add	a3,a5,a0
    dfb8:	872a                	mv	a4,a0
    dfba:	4785                	li	a5,1
    dfbc:	4350                	lw	a2,4(a4)
    dfbe:	0711                	addi	a4,a4,4
    dfc0:	02c787b3          	mul	a5,a5,a2
    dfc4:	fee69ce3          	bne	a3,a4,dfbc <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x112>
    dfc8:	4761                	li	a4,24
    dfca:	f6e79ce3          	bne	a5,a4,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    dfce:	5692                	lw	a3,36(sp)
    dfd0:	470d                	li	a4,3
    dfd2:	46d75163          	bge	a4,a3,e434 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x58a>
    dfd6:	5652                	lw	a2,52(sp)
    dfd8:	46b1                	li	a3,12
    dfda:	f6d614e3          	bne	a2,a3,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    dfde:	46f6                	lw	a3,92(sp)
    dfe0:	44d75a63          	bge	a4,a3,e434 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x58a>
    dfe4:	5736                	lw	a4,108(sp)
    dfe6:	f4f71ee3          	bne	a4,a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    dfea:	4706                	lw	a4,64(sp)
    dfec:	44e05463          	blez	a4,e434 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x58a>
    dff0:	4696                	lw	a3,68(sp)
    dff2:	f4f698e3          	bne	a3,a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    dff6:	4785                	li	a5,1
    dff8:	42f70e63          	beq	a4,a5,e434 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x58a>
    dffc:	46a6                	lw	a3,72(sp)
    dffe:	f4f692e3          	bne	a3,a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e002:	4789                	li	a5,2
    e004:	42f70863          	beq	a4,a5,e434 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x58a>
    e008:	4636                	lw	a2,76(sp)
    e00a:	4785                	li	a5,1
    e00c:	f2f61be3          	bne	a2,a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e010:	478d                	li	a5,3
    e012:	42f70163          	beq	a4,a5,e434 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x58a>
    e016:	4746                	lw	a4,80(sp)
    e018:	47b1                	li	a5,12
    e01a:	f2f714e3          	bne	a4,a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e01e:	5e06                	lw	t3,96(sp)
    e020:	57a2                	lw	a5,40(sp)
    e022:	f3c790e3          	bne	a5,t3,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e026:	5716                	lw	a4,100(sp)
    e028:	57b2                	lw	a5,44(sp)
    e02a:	f0e79ce3          	bne	a5,a4,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e02e:	57a6                	lw	a5,104(sp)
    e030:	56c2                	lw	a3,48(sp)
    e032:	f0f698e3          	bne	a3,a5,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e036:	459a                	lw	a1,132(sp)
    e038:	66c1                	lui	a3,0x10
    e03a:	0685                	addi	a3,a3,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3cf>
    e03c:	f0d593e3          	bne	a1,a3,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e040:	08211683          	lh	a3,130(sp)
    e044:	eec69fe3          	bne	a3,a2,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e048:	08811603          	lh	a2,136(sp)
    e04c:	eed61be3          	bne	a2,a3,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e050:	07c15683          	lhu	a3,124(sp)
    e054:	07a15603          	lhu	a2,122(sp)
    e058:	8ed1                	or	a3,a3,a2
    e05a:	ee0694e3          	bnez	a3,df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e05e:	4f4a                	lw	t5,144(sp)
    e060:	13612823          	sw	s6,304(sp)
    e064:	13712623          	sw	s7,300(sp)
    e068:	13812423          	sw	s8,296(sp)
    e06c:	13912223          	sw	s9,292(sp)
    e070:	13a12023          	sw	s10,288(sp)
    e074:	11b12e23          	sw	s11,284(sp)
    e078:	3a0f1163          	bnez	t5,e41a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x570>
    e07c:	02ee0e33          	mul	t3,t3,a4
    e080:	000a2e83          	lw	t4,0(s4)
    e084:	00092903          	lw	s2,0(s2)
    e088:	000aaf83          	lw	t6,0(s5)
    e08c:	0009a383          	lw	t2,0(s3)
    e090:	483a                	lw	a6,140(sp)
    e092:	00ce8593          	addi	a1,t4,12
    e096:	862a                	mv	a2,a0
    e098:	02fe0e33          	mul	t3,t3,a5
    e09c:	ff458793          	addi	a5,a1,-12
    e0a0:	4701                	li	a4,0
    e0a2:	00078683          	lb	a3,0(a5)
    e0a6:	0785                	addi	a5,a5,1
    e0a8:	9736                	add	a4,a4,a3
    e0aa:	fef59ce3          	bne	a1,a5,e0a2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1f8>
    e0ae:	02e80733          	mul	a4,a6,a4
    e0b2:	0611                	addi	a2,a2,4
    e0b4:	0a1c                	addi	a5,sp,272
    e0b6:	05b1                	addi	a1,a1,12
    e0b8:	fee62e23          	sw	a4,-4(a2)
    e0bc:	fec790e3          	bne	a5,a2,e09c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1f2>
    e0c0:	03c04063          	bgtz	t3,e0e0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x236>
    e0c4:	13012b03          	lw	s6,304(sp)
    e0c8:	12c12b83          	lw	s7,300(sp)
    e0cc:	12812c03          	lw	s8,296(sp)
    e0d0:	12412c83          	lw	s9,292(sp)
    e0d4:	12012d03          	lw	s10,288(sp)
    e0d8:	11c12d83          	lw	s11,284(sp)
    e0dc:	4501                	li	a0,0
    e0de:	bd8d                	j	df50 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xa6>
    e0e0:	4d81                	li	s11,0
    e0e2:	800004b7          	lui	s1,0x80000
    e0e6:	5985                	li	s3,-31
    e0e8:	06000a13          	li	s4,96
    e0ec:	88fe                	mv	a7,t6
    e0ee:	01b38833          	add	a6,t2,s11
    e0f2:	85f6                	mv	a1,t4
    e0f4:	862a                	mv	a2,a0
    e0f6:	4681                	li	a3,0
    e0f8:	00062b03          	lw	s6,0(a2)
    e0fc:	00462b83          	lw	s7,4(a2)
    e100:	00c58793          	addi	a5,a1,12
    e104:	8ada                	mv	s5,s6
    e106:	875e                	mv	a4,s7
    e108:	00090283          	lb	t0,0(s2)
    e10c:	00058303          	lb	t1,0(a1)
    e110:	02530333          	mul	t1,t1,t0
    e114:	9a9a                	add	s5,s5,t1
    e116:	00078303          	lb	t1,0(a5)
    e11a:	02530333          	mul	t1,t1,t0
    e11e:	971a                	add	a4,a4,t1
    e120:	00190283          	lb	t0,1(s2)
    e124:	00158303          	lb	t1,1(a1)
    e128:	02530333          	mul	t1,t1,t0
    e12c:	9a9a                	add	s5,s5,t1
    e12e:	00178303          	lb	t1,1(a5)
    e132:	02530333          	mul	t1,t1,t0
    e136:	971a                	add	a4,a4,t1
    e138:	00290283          	lb	t0,2(s2)
    e13c:	00258303          	lb	t1,2(a1)
    e140:	02530333          	mul	t1,t1,t0
    e144:	9a9a                	add	s5,s5,t1
    e146:	00278303          	lb	t1,2(a5)
    e14a:	02530333          	mul	t1,t1,t0
    e14e:	971a                	add	a4,a4,t1
    e150:	00390283          	lb	t0,3(s2)
    e154:	00358303          	lb	t1,3(a1)
    e158:	02530333          	mul	t1,t1,t0
    e15c:	9a9a                	add	s5,s5,t1
    e15e:	00378303          	lb	t1,3(a5)
    e162:	02530333          	mul	t1,t1,t0
    e166:	971a                	add	a4,a4,t1
    e168:	00490283          	lb	t0,4(s2)
    e16c:	00458303          	lb	t1,4(a1)
    e170:	02530333          	mul	t1,t1,t0
    e174:	9a9a                	add	s5,s5,t1
    e176:	00478303          	lb	t1,4(a5)
    e17a:	02530333          	mul	t1,t1,t0
    e17e:	971a                	add	a4,a4,t1
    e180:	00590283          	lb	t0,5(s2)
    e184:	00558303          	lb	t1,5(a1)
    e188:	02530333          	mul	t1,t1,t0
    e18c:	9a9a                	add	s5,s5,t1
    e18e:	00578303          	lb	t1,5(a5)
    e192:	02530333          	mul	t1,t1,t0
    e196:	971a                	add	a4,a4,t1
    e198:	00690283          	lb	t0,6(s2)
    e19c:	00658303          	lb	t1,6(a1)
    e1a0:	02530333          	mul	t1,t1,t0
    e1a4:	9a9a                	add	s5,s5,t1
    e1a6:	00678303          	lb	t1,6(a5)
    e1aa:	02530333          	mul	t1,t1,t0
    e1ae:	971a                	add	a4,a4,t1
    e1b0:	00790283          	lb	t0,7(s2)
    e1b4:	00758303          	lb	t1,7(a1)
    e1b8:	02530333          	mul	t1,t1,t0
    e1bc:	9a9a                	add	s5,s5,t1
    e1be:	00778303          	lb	t1,7(a5)
    e1c2:	02530333          	mul	t1,t1,t0
    e1c6:	971a                	add	a4,a4,t1
    e1c8:	00890283          	lb	t0,8(s2)
    e1cc:	00858303          	lb	t1,8(a1)
    e1d0:	02530333          	mul	t1,t1,t0
    e1d4:	9a9a                	add	s5,s5,t1
    e1d6:	00878303          	lb	t1,8(a5)
    e1da:	02530333          	mul	t1,t1,t0
    e1de:	971a                	add	a4,a4,t1
    e1e0:	00990283          	lb	t0,9(s2)
    e1e4:	00958303          	lb	t1,9(a1)
    e1e8:	02530333          	mul	t1,t1,t0
    e1ec:	9a9a                	add	s5,s5,t1
    e1ee:	00978303          	lb	t1,9(a5)
    e1f2:	02530333          	mul	t1,t1,t0
    e1f6:	971a                	add	a4,a4,t1
    e1f8:	00a90283          	lb	t0,10(s2)
    e1fc:	00a58303          	lb	t1,10(a1)
    e200:	02530333          	mul	t1,t1,t0
    e204:	9a9a                	add	s5,s5,t1
    e206:	00a78303          	lb	t1,10(a5)
    e20a:	02530333          	mul	t1,t1,t0
    e20e:	971a                	add	a4,a4,t1
    e210:	00b90283          	lb	t0,11(s2)
    e214:	00b58303          	lb	t1,11(a1)
    e218:	02530333          	mul	t1,t1,t0
    e21c:	9a9a                	add	s5,s5,t1
    e21e:	00b78303          	lb	t1,11(a5)
    e222:	02530333          	mul	t1,t1,t0
    e226:	971a                	add	a4,a4,t1
    e228:	02842283          	lw	t0,40(s0)
    e22c:	02442303          	lw	t1,36(s0)
    e230:	0008a783          	lw	a5,0(a7)
    e234:	92b6                	add	t0,t0,a3
    e236:	0002ab03          	lw	s6,0(t0)
    e23a:	9336                	add	t1,t1,a3
    e23c:	00032b83          	lw	s7,0(t1)
    e240:	97d6                	add	a5,a5,s5
    e242:	0a0b6333          	max	t1,s6,zero
    e246:	006797b3          	sll	a5,a5,t1
    e24a:	037792b3          	mulh	t0,a5,s7
    e24e:	40fb8ab3          	sub	s5,s7,a5
    e252:	00978333          	add	t1,a5,s1
    e256:	00133313          	seqz	t1,t1
    e25a:	001aba93          	seqz	s5,s5
    e25e:	006afab3          	and	s5,s5,t1
    e262:	41600333          	neg	t1,s6
    e266:	0a036333          	max	t1,t1,zero
    e26a:	037787b3          	mul	a5,a5,s7
    e26e:	1602c363          	bltz	t0,e3d4 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x52a>
    e272:	40000bb7          	lui	s7,0x40000
    e276:	4c01                	li	s8,0
    e278:	160a9463          	bnez	s5,e3e0 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x536>
    e27c:	193b4263          	blt	s6,s3,e400 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x556>
    e280:	01778b33          	add	s6,a5,s7
    e284:	00fb37b3          	sltu	a5,s6,a5
    e288:	92e2                	add	t0,t0,s8
    e28a:	00578bb3          	add	s7,a5,t0
    e28e:	41fbd793          	srai	a5,s7,0x1f
    e292:	49f79793          	bclri	a5,a5,0x1f
    e296:	9b3e                	add	s6,s6,a5
    e298:	fe030a93          	addi	s5,t1,-32
    e29c:	00fb32b3          	sltu	t0,s6,a5
    e2a0:	41fada93          	srai	s5,s5,0x1f
    e2a4:	286017b3          	bset	a5,zero,t1
    e2a8:	01fb5b13          	srli	s6,s6,0x1f
    e2ac:	0157f7b3          	and	a5,a5,s5
    e2b0:	92de                	add	t0,t0,s7
    e2b2:	2162a2b3          	sh1add	t0,t0,s6
    e2b6:	17fd                	addi	a5,a5,-1
    e2b8:	4017da93          	srai	s5,a5,0x1
    e2bc:	01f2db13          	srli	s6,t0,0x1f
    e2c0:	9ada                	add	s5,s5,s6
    e2c2:	00f2f7b3          	and	a5,t0,a5
    e2c6:	4062d2b3          	sra	t0,t0,t1
    e2ca:	00faa7b3          	slt	a5,s5,a5
    e2ce:	4ada                	lw	s5,148(sp)
    e2d0:	9796                	add	a5,a5,t0
    e2d2:	528a                	lw	t0,160(sp)
    e2d4:	531a                	lw	t1,164(sp)
    e2d6:	97d6                	add	a5,a5,s5
    e2d8:	0a57e7b3          	max	a5,a5,t0
    e2dc:	0a67c7b3          	min	a5,a5,t1
    e2e0:	00f80023          	sb	a5,0(a6)
    e2e4:	02842b83          	lw	s7,40(s0)
    e2e8:	02442b03          	lw	s6,36(s0)
    e2ec:	0048ac03          	lw	s8,4(a7)
    e2f0:	9bb6                	add	s7,s7,a3
    e2f2:	004bab83          	lw	s7,4(s7) # 40000004 <_eusrstack+0x1ffe0004>
    e2f6:	00db07b3          	add	a5,s6,a3
    e2fa:	43dc                	lw	a5,4(a5)
    e2fc:	0a0beb33          	max	s6,s7,zero
    e300:	9762                	add	a4,a4,s8
    e302:	01671733          	sll	a4,a4,s6
    e306:	40e78c33          	sub	s8,a5,a4
    e30a:	00970b33          	add	s6,a4,s1
    e30e:	001c3c13          	seqz	s8,s8
    e312:	001b3b13          	seqz	s6,s6
    e316:	016c7cb3          	and	s9,s8,s6
    e31a:	02f71c33          	mulh	s8,a4,a5
    e31e:	41700b33          	neg	s6,s7
    e322:	0a0b6b33          	max	s6,s6,zero
    e326:	02f70d33          	mul	s10,a4,a5
    e32a:	080c4163          	bltz	s8,e3ac <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x502>
    e32e:	400007b7          	lui	a5,0x40000
    e332:	4701                	li	a4,0
    e334:	080c9263          	bnez	s9,e3b8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x50e>
    e338:	0d3bc463          	blt	s7,s3,e400 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x556>
    e33c:	97ea                	add	a5,a5,s10
    e33e:	9762                	add	a4,a4,s8
    e340:	01a7bbb3          	sltu	s7,a5,s10
    e344:	9bba                	add	s7,s7,a4
    e346:	41fbd713          	srai	a4,s7,0x1f
    e34a:	49f71713          	bclri	a4,a4,0x1f
    e34e:	97ba                	add	a5,a5,a4
    e350:	00e7b733          	sltu	a4,a5,a4
    e354:	fe0b0c13          	addi	s8,s6,-32
    e358:	9bba                	add	s7,s7,a4
    e35a:	41fc5c13          	srai	s8,s8,0x1f
    e35e:	29601733          	bset	a4,zero,s6
    e362:	01877733          	and	a4,a4,s8
    e366:	83fd                	srli	a5,a5,0x1f
    e368:	20fba7b3          	sh1add	a5,s7,a5
    e36c:	177d                	addi	a4,a4,-1
    e36e:	40175b93          	srai	s7,a4,0x1
    e372:	01f7dc13          	srli	s8,a5,0x1f
    e376:	9be2                	add	s7,s7,s8
    e378:	8f7d                	and	a4,a4,a5
    e37a:	4167d7b3          	sra	a5,a5,s6
    e37e:	00eba733          	slt	a4,s7,a4
    e382:	97ba                	add	a5,a5,a4
    e384:	97d6                	add	a5,a5,s5
    e386:	0a57e7b3          	max	a5,a5,t0
    e38a:	0a67c7b3          	min	a5,a5,t1
    e38e:	00f800a3          	sb	a5,1(a6)
    e392:	06a1                	addi	a3,a3,8
    e394:	0621                	addi	a2,a2,8
    e396:	05e1                	addi	a1,a1,24
    e398:	08a1                	addi	a7,a7,8
    e39a:	0809                	addi	a6,a6,2
    e39c:	d5469ee3          	bne	a3,s4,e0f8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x24e>
    e3a0:	0f05                	addi	t5,t5,1
    e3a2:	0de1                	addi	s11,s11,24
    e3a4:	0931                	addi	s2,s2,12
    e3a6:	d1cf0fe3          	beq	t5,t3,e0c4 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x21a>
    e3aa:	b389                	j	e0ec <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x242>
    e3ac:	c00007b7          	lui	a5,0xc0000
    e3b0:	0785                	addi	a5,a5,1 # c0000001 <_eusrstack+0x9ffe0001>
    e3b2:	577d                	li	a4,-1
    e3b4:	f80c82e3          	beqz	s9,e338 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x48e>
    e3b8:	053bc463          	blt	s7,s3,e400 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x556>
    e3bc:	fe0b0793          	addi	a5,s6,-32
    e3c0:	87fd                	srai	a5,a5,0x1f
    e3c2:	29601733          	bset	a4,zero,s6
    e3c6:	8f7d                	and	a4,a4,a5
    e3c8:	177d                	addi	a4,a4,-1
    e3ca:	40175b93          	srai	s7,a4,0x1
    e3ce:	fff48793          	addi	a5,s1,-1 # 7fffffff <_eusrstack+0x5ffdffff>
    e3d2:	b765                	j	e37a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4d0>
    e3d4:	c0000bb7          	lui	s7,0xc0000
    e3d8:	0b85                	addi	s7,s7,1 # c0000001 <_eusrstack+0x9ffe0001>
    e3da:	5c7d                	li	s8,-1
    e3dc:	ea0a80e3          	beqz	s5,e27c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3d2>
    e3e0:	033b4063          	blt	s6,s3,e400 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x556>
    e3e4:	fe030293          	addi	t0,t1,-32
    e3e8:	41f2d293          	srai	t0,t0,0x1f
    e3ec:	286017b3          	bset	a5,zero,t1
    e3f0:	0057f7b3          	and	a5,a5,t0
    e3f4:	17fd                	addi	a5,a5,-1
    e3f6:	4017da93          	srai	s5,a5,0x1
    e3fa:	fff48293          	addi	t0,s1,-1
    e3fe:	b5e1                	j	e2c6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x41c>
    e400:	66e9                	lui	a3,0x1a
    e402:	6669                	lui	a2,0x1a
    e404:	6569                	lui	a0,0x1a
    e406:	2fc68693          	addi	a3,a3,764 # 1a2fc <DevDescr+0x1cc8>
    e40a:	30c60613          	addi	a2,a2,780 # 1a30c <DevDescr+0x1cd8>
    e40e:	36c50513          	addi	a0,a0,876 # 1a36c <DevDescr+0x1d38>
    e412:	16600593          	li	a1,358
    e416:	3f7080ef          	jal	1700c <__assert_func>
    e41a:	13012b03          	lw	s6,304(sp)
    e41e:	12c12b83          	lw	s7,300(sp)
    e422:	12812c03          	lw	s8,296(sp)
    e426:	12412c83          	lw	s9,292(sp)
    e42a:	12012d03          	lw	s10,288(sp)
    e42e:	11c12d83          	lw	s11,284(sp)
    e432:	be01                	j	df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e434:	13612823          	sw	s6,304(sp)
    e438:	13712623          	sw	s7,300(sp)
    e43c:	13812423          	sw	s8,296(sp)
    e440:	13912223          	sw	s9,292(sp)
    e444:	13a12023          	sw	s10,288(sp)
    e448:	11b12e23          	sw	s11,284(sp)
    e44c:	3b3080ef          	jal	16ffe <abort>
