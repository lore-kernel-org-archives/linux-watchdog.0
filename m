Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605187;
	b=d8r271yz44MrVYLJoca0+rRnS2r6iEsAWQEBF3q4HGmmCRIl9lnrkUgUfeQAwRIak0wX
	 fz4TIHSWunpt0Y2m3lrpXXoQZ9yJHiYnm4UnLPfUaeFT+3mTFDgzwKN9t9VWVcXrp2RvG
	 AZlerrehkclAfnvNOw28MExloMGmep6kscZwMFs/nUb0NWjbb1z6oNJCcIIiap4AMG6VJ
	 Tfol8XY/9dhl52gp7bUUd5Rnsjeo+ZbiZd5eMJS/1mGMnaaNDiXNx4jat6rJBMGBrTli7
	 AcIYthEGiO0tdAL0IUNXHc7MgieGx16xz2XWKnQfk37MZ6xYo/MrMMplXGjmawkdP5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
	b=Eoty4Y7yja4hLFCWmXX2YSB3tZPZf0MACSABb2iK/viH6bYWZ2MXuXP6n6bEHwTMyjCt
	 PiW6Huv1+7wawTa8Y9BJrz75DGz/OxEPHOFkNbzD/LW39bBYxHzMfeWi3fXHoSXmVx4nc
	 ISNSoW4R+gpUTglI+0phoxzOp79bIcfBkrkYD/3IxB3mFW3YvSHPh6IYvrP55yA+D+sUf
	 w+9g4vx9Q36AwPxbPvh7tmnmWW+pPh+2sxgaq9hbFdIyh2ikIoGB0oCyNDHXALw/ejTx8
	 NRvpxXiAPqXQtXKDVdQQqo+srSGlIdOT2GgplLZ01cWZTVU6UUGOWR7UpbE36Sv2CDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66E6606A32F
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbuXu2479461
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=; b=HVkxQEXMJMadIM0W
	N5PUsnwZETiElkqcxU04yzAlvPH1n8qiZw29N2A3wPm70rseGWsq08g4qjMUxAM8
	CZ/ipgzBwAlDn9h0xdpZAQ3hrq1hOHZGJ6SHPhtz6tJ9nPOQYpPiTQC0KbSF0JgV
	dDAAz4FgkD8YE3r1erbYKqi3w4hhSBR/fBop42OBJL4H/CVQDx99m7I89/xtu3v+
	Em02PQj7mHBBIdbXlBmpt0BVkwPenQD8raFo/dDVA1bUcGTBkDi5oeOlAo1v+QTC
	lApPsl8CkIU4DbSxy5UcEu2S67QIHJkbXfIHSdBtbJ5ruqihHVeHbKO6t1XmYR4h
	D/D8mQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5au07-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd741db23cso42618137.2
        for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 06:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797605185; x=1798209985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=gMe0+ylvxI2U6gN03MmS4WAkStfLbzC3pk/RxETQ6UvAB5Z0kmSJi82y0mmdlylBku
         gy+70348lRJRr8wvan3PqpSqJPuxj/XAPJdZn7HJ044XuOid+woukP7hjq5/d1qnzZOD
         lynoBmzeyCesCBM8GEx1EGlVGOE0VlXaMhmAeRjb/mOD+TlZcSP9591PJbwqevjCkeKc
         sDCamIFASxglYYGyB1iIzyR6soaTeyxMs5OQ5t1XIKDrM3jpPVyjp/8r4muciPo8u9k6
         09Y5NW/yIQ8yYA3/HoSlgT054CKJuptvYcwOldin7i4B9cJhW5rgfrMZFKJAvSQGf3C3
         jMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605185; x=1798209985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=KjmqymUr8aJeSG8yyirqex0PuZHKK80chhGkg3vr/zhu3tKXOZ1LKgb+JBOWtRRH0I
         ejE4jm7wm1p9p85rnlNz2GqIXs5hbve+c/v/I0aDGcDD0olVG6qy66qkgiMCQx1GmSnd
         coyGW+fmsDsCjALJM8jPgukwJy1Eh9Upz2jSl11PdD1BZXxW/amrVUkgeTLNgUetHkOO
         CqPe4bNkqjwirwjq52X99+kslbGP/HN0Uouf5N6wGFo1TBDTpz7VQ8RMbTRaxmc8oWLm
         MRGRzxc1ckBN4xZr1idlyBQzON+yLGqeye2iAoBIsjhA1ypXz1myr4Hq/2UtmUOhJLwt
         hG3g==
X-Forwarded-Encrypted: i=1; AL+hErFgqpwrIdp2GoeROfvHUREiivz4otXkheUp2xSY/LcT8WPRwsOulYQNkVHXTsAOUJQFjwzwVa83Hh8oqnFQmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEs+osu5hIcum5/TfVAujFDOZDnOqhHj3s/EHPhEOYkcQPvU4qh
	KFR95UGkV45lo/0TVqT1L+4mBXxRp0r6CXsy51mlc5ssD66933jlCaKK9jen52BbCCoTHE1amAs
	aeTdkAvREI/34KBFqzGcJuKyZu9+bjOatMldPyX/rJ25jDzv26XbKo3+3MxmjnBBtJzz8FA==
X-Gm-Gg: AZFdTZcZjeLboX/uaNOD/4fToTbKk02qBWz07JHSDlExqOu1V4wPcOrVrqSk08t7VPb
	B0nPk8Xi53cQMK3yv5uIZEiOovy68FBGpAKxMRRNsrzdWxsJdA2N9PP48svPywCg9WjluPK5WBc
	fYG+wFEPhnwoMBMX/BHwc1U9UJkfccqzL/XTV1b1U9VAr9eGmI2tPKii/W+/5yNW6KYspjMr35L
	THUltqgtczphwivegRPysbX3BZEdjlghw3BjaNkAp4UiFvOA/YdGUGUDMNuyiqPnGNsJFJnmFWY
	BwnSp+6XPhU+CgaaqjlCfY70jladcmXUUWq0R7yEEeTxbfOT2wOqRDJOeNwQuusqTOpS4a6aRWz
	yrzqehPfkm4BK/h1MJM2oorWETexofXHhZ4yCpDTMiIRJAQVLIF3YyD0qVPJp1RsC5OfLzY+syg
	FCw8zb3Q==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978828e0c.0.1797605185031;
        Fri, 18 Dec 2026 06:46:25 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978772e0c.0.1797605184513;
        Fri, 18 Dec 2026 06:46:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm271541466b.6.2026.12.18.06.46.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:46:23 -0800 (PST)
Message-ID: <060c55de-344f-4adf-b58a-67004f57e4fe@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:46:18 +0100
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: lemans: Add PSCRR NVMEM recorder
 node
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck
 <linux@roeck-us.net>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-watchdog@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        =?UTF-8?Q?S=C3=B8ren_Andersen?= <san@skov.dk>,
        Guenter Roeck <groeck@chromium.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        Ahmad Fatoum <a.fatoum@pengutronix.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261214-pscrr-provider-v5-0-cbb8a18272e5@oss.qualcomm.com>
 <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX5eaRH9zvus+z
 h/OW9A76EVzfcamGvC/yXB/XmxQtN0BZ+D3S1HPbndJRAvvYzpTx0kQ+dRYRAg+60W64FKbKupd
 /N69b3ZfeidmnpCV7z9xRtODaJQAwVAEt+K4LaGcViwYkiD4vS+5wRlrkno+1aRK64bVVA4hwc+
 ZaHoCE1W9HwMRqEib+QHk84Y4Cm9JIgqX7cZkS4YgpVvgVBAodxe2Wv/ZGheStwqbdTDexLQXT5
 aV6Nu+9AMR9NYUXZy6mfF8GKZ1jdHlH9Q14jHdyqDWzb/IKgFY+ddVrU6nxB6/mYFeMUaAxxRhq
 HZ4CwhgVjaBX7+CE3fXenEU9rDzLC8rg9ZPhaUMtvbfr5eYgtN7qf7jxWCFDoWhDc2bOS5pSS53
 lztbaOq9dc63YLTd5jfwdNLf5a0wNyzQqtMfp6Ba9p0TxUeaPjtWPRf9wba/95E635cdaGq6Czs
 xvKzTZOIG3kpLTWJxHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfXzpYEMUcPrfmq
 FrRZtNznmtkj2MpUwG4qfAlNuIQtIUo8f6XeRSPaIboVkIhzD7MY1py1Gwzi8lhB86WLLgjE627
 SDeVnw9Ifkhtid4C0fYpXgH34A+NhHo=
X-Proofpoint-ORIG-GUID: YQOIC9Npy-dpvt8reL9mz2eTaxlOPZiq
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b254742 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Edih3973kiYwO-0ptdgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: YQOIC9Npy-dpvt8reL9mz2eTaxlOPZiq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180058

On 12/14/26 10:21 AM, Faruque Ansari wrote:
> The PSCRR NVMEM recorder needs a persistent storage cell to save the
> power state change reason before shutdown or reset. Without a described
> NVMEM cell, the recorder has no platform storage where it can preserve
> that reason for the next boot.
> 
> Add a pscrr-nvmem layout under the PMIC SDAM and describe a one-byte
> cell at offset 0x49. The recorder uses the lower six bits of this cell
> to persist the power state change reason across resets.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
