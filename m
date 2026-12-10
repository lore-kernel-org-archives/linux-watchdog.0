Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886042;
	b=sjFM23en4k4mSPN8ZMx2tMeXALmM/6nM27p+T6vBqqztfwEAiQc80t0TS4lO+QwcZxYk
	 2hbTn7yETLBaGiErZSjtLCXqBwWotNTySJ8UcsehdF0Apz6Kwce5/6hmTF4PpttlhllZA
	 cd8NBaFBCRkt2rKupEdU2if4+fVK2a973JtE491xXz/LZm9Bcs/JhivHUBu3cVAgTlNin
	 QtBBLSdhYmARoR78rJaupzaoHAHasmEv7/6LcaMtgr/dGT0r0gxlM5M2HZIrMUbBP9dFz
	 syrVAhfzxCTNR+ky/9P3eqHDm1lKK+L4mTz73fIYIIEhsr22WrPYkHPonPpLI3ovxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gqgW0fj7sxEmRCxdOBpE6foGINbQSyGTuP0T099tnp0=;
	b=Krh++T+GjTKnOH7NxtPHIPDZfBICx0cPDj20cDlCo1s3RkyS8jkbIQ5R3WemzNJLdqDe
	 ZtYTlxmBP2vCWkUuhOByOyZX6GU31Oip8E079+BIEwpipTeCNjFxHMdYZHYxSpGyQ8zw/
	 8YDMkKV7UwK6xd2gMFcDXH3n3zrGyz9LwEuEuEEwDgES9o7q8qGA7qaHe3xW5EBLMAwFL
	 25rd19cyKgtvxa6eT7ENLqrqCBR2BtxVMO9AYqsyNssOzCLqRXG33pSfC961Jt7C2mtTt
	 ztKL4kXJwubrJu8f3iZTVuwSeJC4glyBRBPrqhUSAyAvgbJMZ2D88L7ngRGQM7GPMag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nt9obbW2;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133B1606A31D;
	Thu, 10 Dec 2026 07:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nt9obbW2
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ne6SX1051836;
	Thu, 10 Dec 2026 07:00:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gqgW0f
	j7sxEmRCxdOBpE6foGINbQSyGTuP0T099tnp0=; b=nt9obbW2xALyWwBXlSZTl7
	vjTZAesStynZm5qFd9IA786w5S7VSBXf7m0A1AOz6/Ql6sZ6IpuJCfG4QGNIvRWV
	g52iczrt48sSKlR9+BBfVfhyX8IHOFW6kx//ZmzVzKazx3U+Q8SK4YFWohIm6ftm
	x+hAyB1Hd+UKDPPOqW+9CUFRK6rRzDH4JFQHUHS1vuY6MmNZfNh8bW1KrrMTfl9G
	nhnfP0EHBzy/lN7/wCOKcYpzIr/uf5RQgX5xDwW+hOJmBzt+RI+/euilHMAuhfaQ
	M6wHTJUxlgy7R6Ag9UrEI+0zDlZnR0r8GC3ECsY3qomuQEmGSvPonegF4QU0a0Yg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43g1fa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:18 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6ofme656065;
	Thu, 10 Dec 2026 07:00:18 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84p2jy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:18 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA70Hgc19989170
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:17 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6945158059;
	Thu, 10 Dec 2026 07:00:17 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A15E15805F;
	Thu, 10 Dec 2026 07:00:11 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:11 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        kvm@vger.kernel.org, Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
Date: Thu, 10 Dec 2026 12:30:09 +0530
Message-ID: <179688591769.472712.15121442737095098639.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
References: <179635170533.74470.14039483594135636314@163.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX5uF0EUR7v7cn
 227blqpAJm1Vn+4iNWa3QpEJ8ecb+cX8tzRETaN0FSZeqSelyBzzTGGewf2CB7Ttw55WOvQh0LU
 MHALJ/MdknW7HOwfMGadD1Lt4qCdbOGM9w7OOeEGSDDqT8paHX1HNeOixK8oRkN36ROmkaMjpbo
 5ubMVxuz/UvVkw3wvKH5NkWyTf76x5fHjGUa8b7NrVlbtPnJChHqIpD4VS/S2gf+xdy84dnlzu0
 DxWnOR3TFNvpf7qJ5cEEYFAjhqOmNTkD2BmzimidzfS57fZSHKPDmc3kRIc4927zBMzCXp+njOn
 8//FN8xb1QRp8+sxp73rJoEI0LM57492nSgP7jWDRpNVBXMX9tkX2ViJu7dy3pGAlhBg2bSMtgX
 8qRehiKcOxcEy4LEscki+EP1tqkwst1op+hLmDk5EFGnuEEu1XVeQ3isyGr+TYD8Ct18Yzt5Vjy
 sRpAwRboedZem4uIJPw==
X-Proofpoint-GUID: 70SWUgmGTg1qQuqJeDeJquObuSW7quBN
X-Proofpoint-ORIG-GUID: 9H8gMy0NazlRXNPye_Km1Hx-hGalDIfx
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a4e03 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=BSsarqAAfOKWU70jPawA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX34rwtwW7rnOk
 41ZVPNRT4kFqJuBjaBymepnKCwfYxsXo5Y9CXG5wFXMwVkfUpBxBfAXBiLELOLuiuQ/XnritiBG
 fDFpblYksh0dCRrzL+wZE9WG8A2RNoU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027

On Fri, 04 Dec 2026 10:35:05 +0800, Pengpeng Hou wrote:
> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
> 
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
      https://git.kernel.org/powerpc/c/4e5ad12cf59e0c4bba7b474d04c1d282619712f3

cheers
