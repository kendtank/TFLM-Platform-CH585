
obj/ch585_deep_opt/node2_weight_correction_asm_split/O2/TFLM-Platform-CH585.elf：     文件格式 elf32-littleriscv


Disassembly of section .text:

0000deaa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)>:
    deaa:	710d                	addi	sp,sp,-352
    deac:	14812c23          	sw	s0,344(sp)
    deb0:	842a                	mv	s0,a0
    deb2:	0808                	addi	a0,sp,16
    deb4:	14112e23          	sw	ra,348(sp)
    deb8:	14912a23          	sw	s1,340(sp)
    debc:	15212823          	sw	s2,336(sp)
    dec0:	84ae                	mv	s1,a1
    dec2:	15312623          	sw	s3,332(sp)
    dec6:	15412423          	sw	s4,328(sp)
    deca:	15512223          	sw	s5,324(sp)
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
    df10:	0128                	addi	a0,sp,136
    df12:	8bbf70ef          	jal	57cc <tflite::micro::ConvParamsQuantized(tflite::micro::TfLiteConvParams const&, tflite::micro::OpDataConv const&)>
    df16:	85ca                	mv	a1,s2
    df18:	1848                	addi	a0,sp,52
    df1a:	c13fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df1e:	85d2                	mv	a1,s4
    df20:	0888                	addi	a0,sp,80
    df22:	c0bfd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df26:	85ce                	mv	a1,s3
    df28:	10e8                	addi	a0,sp,108
    df2a:	c03fd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    df2e:	5752                	lw	a4,52(sp)
    df30:	4691                	li	a3,4
    df32:	4781                	li	a5,0
    df34:	02d70e63          	beq	a4,a3,df70 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xc6>
    df38:	00892703          	lw	a4,8(s2)
    df3c:	46a5                	li	a3,9
    df3e:	04d70563          	beq	a4,a3,df88 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xde>
    df42:	656d                	lui	a0,0x1b
    df44:	40850513          	addi	a0,a0,1032 # 1b408 <DevDescr+0x2db8>
    df48:	4589                	li	a1,2
    df4a:	be2fe0ef          	jal	c32c <MicroPrintf(char const*, ...)>
    df4e:	4505                	li	a0,1
    df50:	15c12083          	lw	ra,348(sp)
    df54:	15812403          	lw	s0,344(sp)
    df58:	15412483          	lw	s1,340(sp)
    df5c:	15012903          	lw	s2,336(sp)
    df60:	14c12983          	lw	s3,332(sp)
    df64:	14812a03          	lw	s4,328(sp)
    df68:	14412a83          	lw	s5,324(sp)
    df6c:	6135                	addi	sp,sp,352
    df6e:	8082                	ret
    df70:	46c6                	lw	a3,80(sp)
    df72:	fce693e3          	bne	a3,a4,df38 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x8e>
    df76:	57b6                	lw	a5,108(sp)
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
    dfa4:	15612023          	sw	s6,320(sp)
    dfa8:	0c010b13          	addi	s6,sp,192
    dfac:	855a                	mv	a0,s6
    dfae:	85d6                	mv	a1,s5
    dfb0:	b7dfd0ef          	jal	bb2c <tflite::micro::GetTensorShape(tflite::micro::TfLiteEvalTensor const*)>
    dfb4:	478e                	lw	a5,192(sp)
    dfb6:	12f05963          	blez	a5,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    dfba:	2167c6b3          	sh2add	a3,a5,s6
    dfbe:	875a                	mv	a4,s6
    dfc0:	4785                	li	a5,1
    dfc2:	4350                	lw	a2,4(a4)
    dfc4:	0711                	addi	a4,a4,4
    dfc6:	02c787b3          	mul	a5,a5,a2
    dfca:	fee69ce3          	bne	a3,a4,dfc2 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x118>
    dfce:	4761                	li	a4,24
    dfd0:	10e79c63          	bne	a5,a4,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    dfd4:	56d2                	lw	a3,52(sp)
    dfd6:	470d                	li	a4,3
    dfd8:	46d75f63          	bge	a4,a3,e456 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5ac>
    dfdc:	4616                	lw	a2,68(sp)
    dfde:	46b1                	li	a3,12
    dfe0:	10d61463          	bne	a2,a3,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    dfe4:	56b6                	lw	a3,108(sp)
    dfe6:	46d75863          	bge	a4,a3,e456 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5ac>
    dfea:	5776                	lw	a4,124(sp)
    dfec:	0ef71e63          	bne	a4,a5,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    dff0:	4746                	lw	a4,80(sp)
    dff2:	46e05263          	blez	a4,e456 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5ac>
    dff6:	46d6                	lw	a3,84(sp)
    dff8:	0ef69863          	bne	a3,a5,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    dffc:	4785                	li	a5,1
    dffe:	44f70c63          	beq	a4,a5,e456 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5ac>
    e002:	46e6                	lw	a3,88(sp)
    e004:	0ef69263          	bne	a3,a5,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e008:	4789                	li	a5,2
    e00a:	44f70663          	beq	a4,a5,e456 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5ac>
    e00e:	45f6                	lw	a1,92(sp)
    e010:	4785                	li	a5,1
    e012:	0cf59b63          	bne	a1,a5,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e016:	478d                	li	a5,3
    e018:	42f70f63          	beq	a4,a5,e456 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x5ac>
    e01c:	5706                	lw	a4,96(sp)
    e01e:	47b1                	li	a5,12
    e020:	0cf71463          	bne	a4,a5,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e024:	57c6                	lw	a5,112(sp)
    e026:	5762                	lw	a4,56(sp)
    e028:	0cf71063          	bne	a4,a5,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e02c:	56d6                	lw	a3,116(sp)
    e02e:	5772                	lw	a4,60(sp)
    e030:	0ad71c63          	bne	a4,a3,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e034:	5766                	lw	a4,120(sp)
    e036:	4606                	lw	a2,64(sp)
    e038:	0ae61863          	bne	a2,a4,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e03c:	455a                	lw	a0,148(sp)
    e03e:	6641                	lui	a2,0x10
    e040:	0605                	addi	a2,a2,1 # 10001 <tflite::micro::TfLiteStatus depthwise_fast::EvalNode<false, 1, 27, 20, 12, 1>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3b1>
    e042:	0ac51363          	bne	a0,a2,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e046:	09211603          	lh	a2,146(sp)
    e04a:	08b61f63          	bne	a2,a1,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e04e:	09811583          	lh	a1,152(sp)
    e052:	08c59b63          	bne	a1,a2,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e056:	08c15603          	lhu	a2,140(sp)
    e05a:	08a15583          	lhu	a1,138(sp)
    e05e:	8e4d                	or	a2,a2,a1
    e060:	e641                	bnez	a2,e0e8 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x23e>
    e062:	560a                	lw	a2,160(sp)
    e064:	13b12623          	sw	s11,300(sp)
    e068:	13712e23          	sw	s7,316(sp)
    e06c:	13812c23          	sw	s8,312(sp)
    e070:	13912a23          	sw	s9,308(sp)
    e074:	13a12823          	sw	s10,304(sp)
    e078:	8db2                	mv	s11,a2
    e07a:	3c061163          	bnez	a2,e43c <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x592>
    e07e:	02d787b3          	mul	a5,a5,a3
    e082:	000a2683          	lw	a3,0(s4)
    e086:	00092603          	lw	a2,0(s2)
    e08a:	487a                	lw	a6,156(sp)
    e08c:	8d36                	mv	s10,a3
    e08e:	000aa683          	lw	a3,0(s5)
    e092:	00cd0593          	addi	a1,s10,12
    e096:	855a                	mv	a0,s6
    e098:	c236                	sw	a3,4(sp)
    e09a:	0009a683          	lw	a3,0(s3)
    e09e:	02e78cb3          	mul	s9,a5,a4
    e0a2:	c436                	sw	a3,8(sp)
    e0a4:	ff458793          	addi	a5,a1,-12
    e0a8:	4701                	li	a4,0
    e0aa:	00078683          	lb	a3,0(a5)
    e0ae:	0785                	addi	a5,a5,1
    e0b0:	9736                	add	a4,a4,a3
    e0b2:	fef59ce3          	bne	a1,a5,e0aa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x200>
    e0b6:	02e80733          	mul	a4,a6,a4
    e0ba:	0511                	addi	a0,a0,4
    e0bc:	121c                	addi	a5,sp,288
    e0be:	05b1                	addi	a1,a1,12
    e0c0:	fee52e23          	sw	a4,-4(a0)
    e0c4:	fea790e3          	bne	a5,a0,e0a4 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x1fa>
    e0c8:	03904363          	bgtz	s9,e0ee <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x244>
    e0cc:	14012b03          	lw	s6,320(sp)
    e0d0:	13c12b83          	lw	s7,316(sp)
    e0d4:	13812c03          	lw	s8,312(sp)
    e0d8:	13412c83          	lw	s9,308(sp)
    e0dc:	13012d03          	lw	s10,304(sp)
    e0e0:	12c12d83          	lw	s11,300(sp)
    e0e4:	4501                	li	a0,0
    e0e6:	b5ad                	j	df50 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0xa6>
    e0e8:	14012b03          	lw	s6,320(sp)
    e0ec:	bd99                	j	df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e0ee:	c602                	sw	zero,12(sp)
    e0f0:	800004b7          	lui	s1,0x80000
    e0f4:	5905                	li	s2,-31
    e0f6:	06000a93          	li	s5,96
    e0fa:	47a2                	lw	a5,8(sp)
    e0fc:	4732                	lw	a4,12(sp)
    e0fe:	4512                	lw	a0,4(sp)
    e100:	86ea                	mv	a3,s10
    e102:	00e78fb3          	add	t6,a5,a4
    e106:	88da                	mv	a7,s6
    e108:	4801                	li	a6,0
    e10a:	0008ab83          	lw	s7,0(a7)
    e10e:	0048ac03          	lw	s8,4(a7)
    e112:	00c68593          	addi	a1,a3,12
    e116:	8a5e                	mv	s4,s7
    e118:	4701                	li	a4,0
    e11a:	87e2                	mv	a5,s8
    e11c:	4981                	li	s3,0
    e11e:	00060283          	lb	t0,0(a2)
    e122:	00160303          	lb	t1,1(a2)
    e126:	00068383          	lb	t2,0(a3)
    e12a:	00058e03          	lb	t3,0(a1)
    e12e:	00168e83          	lb	t4,1(a3)
    e132:	00158f03          	lb	t5,1(a1)
    e136:	025383b3          	mul	t2,t2,t0
    e13a:	025e0e33          	mul	t3,t3,t0
    e13e:	026e8eb3          	mul	t4,t4,t1
    e142:	026f0f33          	mul	t5,t5,t1
    e146:	9a1e                	add	s4,s4,t2
    e148:	97f2                	add	a5,a5,t3
    e14a:	9776                	add	a4,a4,t4
    e14c:	99fa                	add	s3,s3,t5
    e14e:	00260283          	lb	t0,2(a2)
    e152:	00360303          	lb	t1,3(a2)
    e156:	00268383          	lb	t2,2(a3)
    e15a:	00258e03          	lb	t3,2(a1)
    e15e:	00368e83          	lb	t4,3(a3)
    e162:	00358f03          	lb	t5,3(a1)
    e166:	025383b3          	mul	t2,t2,t0
    e16a:	025e0e33          	mul	t3,t3,t0
    e16e:	026e8eb3          	mul	t4,t4,t1
    e172:	026f0f33          	mul	t5,t5,t1
    e176:	9a1e                	add	s4,s4,t2
    e178:	97f2                	add	a5,a5,t3
    e17a:	9776                	add	a4,a4,t4
    e17c:	99fa                	add	s3,s3,t5
    e17e:	00460283          	lb	t0,4(a2)
    e182:	00560303          	lb	t1,5(a2)
    e186:	00468383          	lb	t2,4(a3)
    e18a:	00458e03          	lb	t3,4(a1)
    e18e:	00568e83          	lb	t4,5(a3)
    e192:	00558f03          	lb	t5,5(a1)
    e196:	025383b3          	mul	t2,t2,t0
    e19a:	025e0e33          	mul	t3,t3,t0
    e19e:	026e8eb3          	mul	t4,t4,t1
    e1a2:	026f0f33          	mul	t5,t5,t1
    e1a6:	9a1e                	add	s4,s4,t2
    e1a8:	97f2                	add	a5,a5,t3
    e1aa:	9776                	add	a4,a4,t4
    e1ac:	99fa                	add	s3,s3,t5
    e1ae:	00660283          	lb	t0,6(a2)
    e1b2:	00760303          	lb	t1,7(a2)
    e1b6:	00668383          	lb	t2,6(a3)
    e1ba:	00658e03          	lb	t3,6(a1)
    e1be:	00768e83          	lb	t4,7(a3)
    e1c2:	00758f03          	lb	t5,7(a1)
    e1c6:	025383b3          	mul	t2,t2,t0
    e1ca:	025e0e33          	mul	t3,t3,t0
    e1ce:	026e8eb3          	mul	t4,t4,t1
    e1d2:	026f0f33          	mul	t5,t5,t1
    e1d6:	9a1e                	add	s4,s4,t2
    e1d8:	97f2                	add	a5,a5,t3
    e1da:	9776                	add	a4,a4,t4
    e1dc:	99fa                	add	s3,s3,t5
    e1de:	00860283          	lb	t0,8(a2)
    e1e2:	00960303          	lb	t1,9(a2)
    e1e6:	00868383          	lb	t2,8(a3)
    e1ea:	00858e03          	lb	t3,8(a1)
    e1ee:	00968e83          	lb	t4,9(a3)
    e1f2:	00958f03          	lb	t5,9(a1)
    e1f6:	025383b3          	mul	t2,t2,t0
    e1fa:	025e0e33          	mul	t3,t3,t0
    e1fe:	026e8eb3          	mul	t4,t4,t1
    e202:	026f0f33          	mul	t5,t5,t1
    e206:	9a1e                	add	s4,s4,t2
    e208:	97f2                	add	a5,a5,t3
    e20a:	9776                	add	a4,a4,t4
    e20c:	99fa                	add	s3,s3,t5
    e20e:	00a60283          	lb	t0,10(a2)
    e212:	00b60303          	lb	t1,11(a2)
    e216:	00a68383          	lb	t2,10(a3)
    e21a:	00a58e03          	lb	t3,10(a1)
    e21e:	00b68e83          	lb	t4,11(a3)
    e222:	00b58f03          	lb	t5,11(a1)
    e226:	025383b3          	mul	t2,t2,t0
    e22a:	025e0e33          	mul	t3,t3,t0
    e22e:	026e8eb3          	mul	t4,t4,t1
    e232:	026f0f33          	mul	t5,t5,t1
    e236:	9a1e                	add	s4,s4,t2
    e238:	97f2                	add	a5,a5,t3
    e23a:	9776                	add	a4,a4,t4
    e23c:	99fa                	add	s3,s3,t5
    e23e:	02842303          	lw	t1,40(s0)
    e242:	504c                	lw	a1,36(s0)
    e244:	00052e83          	lw	t4,0(a0)
    e248:	9342                	add	t1,t1,a6
    e24a:	00032e03          	lw	t3,0(t1)
    e24e:	95c2                	add	a1,a1,a6
    e250:	9752                	add	a4,a4,s4
    e252:	9776                	add	a4,a4,t4
    e254:	0005ae83          	lw	t4,0(a1)
    e258:	0a0e65b3          	max	a1,t3,zero
    e25c:	00b71733          	sll	a4,a4,a1
    e260:	03d71f33          	mulh	t5,a4,t4
    e264:	40ee8333          	sub	t1,t4,a4
    e268:	009705b3          	add	a1,a4,s1
    e26c:	0015b593          	seqz	a1,a1
    e270:	00133313          	seqz	t1,t1
    e274:	00b37333          	and	t1,t1,a1
    e278:	41c005b3          	neg	a1,t3
    e27c:	0a05e5b3          	max	a1,a1,zero
    e280:	03d70733          	mul	a4,a4,t4
    e284:	160f4963          	bltz	t5,e3f6 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x54c>
    e288:	400002b7          	lui	t0,0x40000
    e28c:	4e81                	li	t4,0
    e28e:	16031a63          	bnez	t1,e402 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x558>
    e292:	192e4863          	blt	t3,s2,e422 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x578>
    e296:	00570e33          	add	t3,a4,t0
    e29a:	00ee3333          	sltu	t1,t3,a4
    e29e:	01df0733          	add	a4,t5,t4
    e2a2:	00e30eb3          	add	t4,t1,a4
    e2a6:	41fed713          	srai	a4,t4,0x1f
    e2aa:	49f71713          	bclri	a4,a4,0x1f
    e2ae:	9e3a                	add	t3,t3,a4
    e2b0:	fe058f13          	addi	t5,a1,-32
    e2b4:	00ee3333          	sltu	t1,t3,a4
    e2b8:	41ff5f13          	srai	t5,t5,0x1f
    e2bc:	28b01733          	bset	a4,zero,a1
    e2c0:	9376                	add	t1,t1,t4
    e2c2:	01fe5e13          	srli	t3,t3,0x1f
    e2c6:	01e77733          	and	a4,a4,t5
    e2ca:	21c32333          	sh1add	t1,t1,t3
    e2ce:	177d                	addi	a4,a4,-1
    e2d0:	40175e13          	srai	t3,a4,0x1
    e2d4:	01f35e93          	srli	t4,t1,0x1f
    e2d8:	9e76                	add	t3,t3,t4
    e2da:	00e37733          	and	a4,t1,a4
    e2de:	40b35333          	sra	t1,t1,a1
    e2e2:	00ee2733          	slt	a4,t3,a4
    e2e6:	5e1a                	lw	t3,164(sp)
    e2e8:	971a                	add	a4,a4,t1
    e2ea:	534a                	lw	t1,176(sp)
    e2ec:	55da                	lw	a1,180(sp)
    e2ee:	9772                	add	a4,a4,t3
    e2f0:	0a676733          	max	a4,a4,t1
    e2f4:	0ab74733          	min	a4,a4,a1
    e2f8:	00ef8023          	sb	a4,0(t6)
    e2fc:	02842e83          	lw	t4,40(s0)
    e300:	02442283          	lw	t0,36(s0)
    e304:	00452383          	lw	t2,4(a0)
    e308:	9ec2                	add	t4,t4,a6
    e30a:	004eaf03          	lw	t5,4(t4)
    e30e:	01028733          	add	a4,t0,a6
    e312:	00472283          	lw	t0,4(a4)
    e316:	97ce                	add	a5,a5,s3
    e318:	979e                	add	a5,a5,t2
    e31a:	0a0f6733          	max	a4,t5,zero
    e31e:	00e797b3          	sll	a5,a5,a4
    e322:	40f28eb3          	sub	t4,t0,a5
    e326:	00978733          	add	a4,a5,s1
    e32a:	001ebe93          	seqz	t4,t4
    e32e:	00173713          	seqz	a4,a4
    e332:	00eef3b3          	and	t2,t4,a4
    e336:	02579733          	mulh	a4,a5,t0
    e33a:	41e00eb3          	neg	t4,t5
    e33e:	0a0eeeb3          	max	t4,t4,zero
    e342:	025787b3          	mul	a5,a5,t0
    e346:	08074463          	bltz	a4,e3ce <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x524>
    e34a:	400002b7          	lui	t0,0x40000
    e34e:	4981                	li	s3,0
    e350:	08039563          	bnez	t2,e3da <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x530>
    e354:	0d2f4763          	blt	t5,s2,e422 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x578>
    e358:	92be                	add	t0,t0,a5
    e35a:	00f2bf33          	sltu	t5,t0,a5
    e35e:	974e                	add	a4,a4,s3
    e360:	9f3a                	add	t5,t5,a4
    e362:	41ff5713          	srai	a4,t5,0x1f
    e366:	49f71713          	bclri	a4,a4,0x1f
    e36a:	005707b3          	add	a5,a4,t0
    e36e:	00e7b733          	sltu	a4,a5,a4
    e372:	fe0e8293          	addi	t0,t4,-32
    e376:	9f3a                	add	t5,t5,a4
    e378:	41f2d293          	srai	t0,t0,0x1f
    e37c:	29d01733          	bset	a4,zero,t4
    e380:	00577733          	and	a4,a4,t0
    e384:	83fd                	srli	a5,a5,0x1f
    e386:	20ff27b3          	sh1add	a5,t5,a5
    e38a:	177d                	addi	a4,a4,-1
    e38c:	40175f13          	srai	t5,a4,0x1
    e390:	01f7d293          	srli	t0,a5,0x1f
    e394:	9f16                	add	t5,t5,t0
    e396:	8f7d                	and	a4,a4,a5
    e398:	41d7d7b3          	sra	a5,a5,t4
    e39c:	00ef2733          	slt	a4,t5,a4
    e3a0:	97ba                	add	a5,a5,a4
    e3a2:	97f2                	add	a5,a5,t3
    e3a4:	0a67e7b3          	max	a5,a5,t1
    e3a8:	0ab7c7b3          	min	a5,a5,a1
    e3ac:	00ff80a3          	sb	a5,1(t6)
    e3b0:	0821                	addi	a6,a6,8
    e3b2:	08a1                	addi	a7,a7,8
    e3b4:	06e1                	addi	a3,a3,24
    e3b6:	0521                	addi	a0,a0,8
    e3b8:	0f89                	addi	t6,t6,2
    e3ba:	d55818e3          	bne	a6,s5,e10a <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x260>
    e3be:	47b2                	lw	a5,12(sp)
    e3c0:	0d85                	addi	s11,s11,1
    e3c2:	0631                	addi	a2,a2,12
    e3c4:	07e1                	addi	a5,a5,24
    e3c6:	c63e                	sw	a5,12(sp)
    e3c8:	d19d82e3          	beq	s11,s9,e0cc <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x222>
    e3cc:	b33d                	j	e0fa <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x250>
    e3ce:	c00002b7          	lui	t0,0xc0000
    e3d2:	0285                	addi	t0,t0,1 # c0000001 <_eusrstack+0x9ffe0001>
    e3d4:	59fd                	li	s3,-1
    e3d6:	f6038fe3          	beqz	t2,e354 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4aa>
    e3da:	052f4463          	blt	t5,s2,e422 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x578>
    e3de:	fe0e8793          	addi	a5,t4,-32
    e3e2:	87fd                	srai	a5,a5,0x1f
    e3e4:	29d01733          	bset	a4,zero,t4
    e3e8:	8f7d                	and	a4,a4,a5
    e3ea:	177d                	addi	a4,a4,-1
    e3ec:	40175f13          	srai	t5,a4,0x1
    e3f0:	fff48793          	addi	a5,s1,-1 # 7fffffff <_eusrstack+0x5ffdffff>
    e3f4:	b755                	j	e398 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x4ee>
    e3f6:	c00002b7          	lui	t0,0xc0000
    e3fa:	0285                	addi	t0,t0,1 # c0000001 <_eusrstack+0x9ffe0001>
    e3fc:	5efd                	li	t4,-1
    e3fe:	e8030ae3          	beqz	t1,e292 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x3e8>
    e402:	032e4063          	blt	t3,s2,e422 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x578>
    e406:	fe058313          	addi	t1,a1,-32
    e40a:	41f35313          	srai	t1,t1,0x1f
    e40e:	28b01733          	bset	a4,zero,a1
    e412:	00677733          	and	a4,a4,t1
    e416:	177d                	addi	a4,a4,-1
    e418:	40175e13          	srai	t3,a4,0x1
    e41c:	fff48313          	addi	t1,s1,-1
    e420:	bd7d                	j	e2de <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x434>
    e422:	66e9                	lui	a3,0x1a
    e424:	6669                	lui	a2,0x1a
    e426:	6569                	lui	a0,0x1a
    e428:	31868693          	addi	a3,a3,792 # 1a318 <DevDescr+0x1cc8>
    e42c:	32860613          	addi	a2,a2,808 # 1a328 <DevDescr+0x1cd8>
    e430:	38850513          	addi	a0,a0,904 # 1a388 <DevDescr+0x1d38>
    e434:	16600593          	li	a1,358
    e438:	3f3080ef          	jal	1702a <__assert_func>
    e43c:	14012b03          	lw	s6,320(sp)
    e440:	13c12b83          	lw	s7,316(sp)
    e444:	13812c03          	lw	s8,312(sp)
    e448:	13412c83          	lw	s9,308(sp)
    e44c:	13012d03          	lw	s10,304(sp)
    e450:	12c12d83          	lw	s11,300(sp)
    e454:	b4fd                	j	df42 <tflite::micro::TfLiteStatus pointwise::EvalConv<2, 12, 24, false>(tflite::micro::TfLiteContext*, tflite::micro::TfLiteNode*)+0x98>
    e456:	13712e23          	sw	s7,316(sp)
    e45a:	13812c23          	sw	s8,312(sp)
    e45e:	13912a23          	sw	s9,308(sp)
    e462:	13a12823          	sw	s10,304(sp)
    e466:	13b12623          	sw	s11,300(sp)
    e46a:	3b3080ef          	jal	1701c <abort>
