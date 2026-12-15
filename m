Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352390;
	b=3W6aIm1AhLDHfN3Ay/+VsYICdAUfc+Krz3zAUF2UE5puACFCm9UHzY8DS1lS7aa8TFsb
	 0AmBuvwJpMAecUcyokYHxRzKqSTkxmjsjZuA7uGlutNkzdRMnY8arnwQIURaTuUmNyd//
	 us/Z3E3e5+CUDH0Nxf44XC6PkuAb0j6aafDNUb+wNaFex6h6eouUJkA0fy+pa68iFZp6R
	 dOMFzrUvP1CQWm5XBBsEtA0yt5Pwr/8pUWDgeYArFqopHm/4BNw/fo9zkG/NTs1EPmJ2X
	 H5nfPbtZIDptZVy77TZYTxMHvKq0RpqTsnwj/xZRZ86x7Yo8yGLvdmAg6pUJpA1nnNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=;
	b=hJIQPOsnMcPJuHapvKqwwQa44r3s59eFiti8XBc61jCSt19lVzyGLXs4hz83C4I00kLd
	 c5998RB43oeMKEE4tuoiunpOgjaL98pxPL7za5LHCjs2YDl3Jse2lwzAPw0O7uGT9/Bra
	 rwHgXgd1VbrzDQEIRdan1ScXQsbH0ZMZ1X/s8C8ULavz1TfE851IJpUx83htunBFQb07d
	 ++Y/lEzn6Y0CAGvJiWU79H1ib7ZADyPd3UUeNw6Oqem25lbYjpIVzlbApiQDF+2DWtWJt
	 PQL5CAljnimMNfHMaCrqgzx4WuA760rE5sxjvqw8BDCyoZHlJqu61YH4071+r1OgKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JvoUWF/l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTZHEF3o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF36606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JvoUWF/l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTZHEF3o
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFt3MH744034
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=; b=JvoUWF/levg1Lw8V
	8M3XkIyINg1e+w99QQ86MWuUSSOK476h4lENqzlh2F8slkGUhNzU+xWjUZCuCViT
	xIySKkFLCIO0f+HLIdWSndaM9F4xpgxdHDU7vZ8z7JcrCPIj2HP/Uui7ogpuqR4s
	dsTVCtETYE1voY11c8gdLv1FdvrH+5sacj6W3AUlXs+zjZKANX/MhQ7DD4Zpj/9v
	OGzoKZaeEuKcwnoKkORM1Na3u2lgbTLBRU1fOf7erk5ypCSCD2ZGeuyaC9Keze9e
	Te8L4MYujVFNALHoaZBxIbJOj9/zew0D3Iuqo5IQD0PH50fiX+q7Y+labVT0fdwG
	PpI1Kw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m485fs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:33:09 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9833e1390beso21526241.0
        for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 08:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352388; x=1797957188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=;
        b=GTZHEF3oGPsP5dr25NkKlWwJe3KYc2qdMKnAVTLFfvozpjgwLHHG57D34pz5vl561x
         RNCZ+k2OlLaibNMLoSHaWkS2sZ9cmd7bkbswApWJ7MSS+3Pz+iRX/4YOLbUuH+nmNLqF
         ffj9L4z9zwWLbruVTXX/+mTWAyWTfh4eiqLC3BU5PuWd1/6oJ0lr4ob5udfzCtv97xXU
         q1wWWyZWkTdwTGWbkLEH1qP3WD9N1/0wtMrWl7eQM0KgMnj1FV35SWPSxKc/cngOL50M
         3sXUAUGzqRqIsWs4pJObPCMQFT8qsqy3JgkC+ZTBjTtgyT+XCbWow2jYXUyfCCyuyi6U
         tirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352388; x=1797957188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=;
        b=PYSYL1oTVzg8ucjsfmG5KNpQ07I2CQMB3U3ZEUv9wkE98rbBE+RVersx7wZM77/u4b
         6NXyOjGRHBqfvyKpk3+ejXdWeRfnQ2tfmuGnNZD4j9pclCIssL0Uq2nZisO/n/Zxabnf
         kdNEViSd3lProcSCM4oa5RWOPK+/0/SdtKntGy00ePOiiv8OT/8zum21K/lBDcrhcRwX
         jyr5+cFoVFRUcO9f2J89SgSPyUoxEaDdROofZvU+80vIwe8B84fGOdEdcR2zES1J4A+g
         OiGASo/0MEIjmzyfdtXG/YBqQVa/ooVRYZue/M6YsbqwlH6w0d2zbSiUr3YLMr7XsBtg
         B3kQ==
X-Forwarded-Encrypted: i=1; AL+hErExF0xx9eD+SrlGTLDf+U9AebHEWf5MUfQTV/FKcP0yUlgrGFHP2mCL5JRs6DXVe70yDADoPQOlInzqYADtrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFC8I/OEqPa4zLes83R/DzzUSfEPYNPPyYiTuLfeMiN9OMrxbga
	fWJQ3M5+sx1RZAkhl8mKpK5AMQIJk5vdp/oEdNbsFVi6F5JjXkkv/pRuuMUoSmN4LpMbXKgp+93
	7CK2TXDg2R787lgRS3ckUFyxKrhisUaJD5OjBxoZdTaeukiU+mTMMsubAVv8LM6ojMbZ+2A==
X-Gm-Gg: AZFdTZd8cB1YM/QNT88cAWgBZ5vaPAdai2yAE70kbjXdppGCDNPAOy951WiKpd3zX0o
	t4QTfBrDc/GOniEDBBCbYOZ5XaH2oKhDm3YaagdAXocEuZoGimGYvyNuej6CJj+L1q2tWAGn8QZ
	V9OB7C9Uv/N86+wvc7XUoFOB58BkEBr4yj+/vIHyaTZ6IcZ0TkZx7QCkZqhOae/eMrCSRe07UUA
	l7Vjlc/lxRjSnwcdUpkrZ4QImlzqea8nM7dnrthRpHZF4t6HGkKkTuFtn944grkZIfRTj35YhLO
	bQHhYu2c9D4Nzh80WrU6EaRSP0FRw3pGVFha9LmZsIsj9s17QkTr7/ZDUvxcVdhf1uHhsyYf5RB
	DuMmCTEioUWXmG4jE6oCw50D9jr/c0dw2v4RpTmkGa4KDYi1db+h5HqWZL8sAqULGbd5xHOs=
X-Received: by 2002:a05:6122:4a0d:10b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f1ab3e1a3cmr195176e0c.1.1797352388276;
        Tue, 15 Dec 2026 08:33:08 -0800 (PST)
X-Received: by 2002:a05:6122:4a0d:10b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f1ab3e1a3cmr195107e0c.1.1797352387714;
        Tue, 15 Dec 2026 08:33:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783fbc0sm77549766b.46.2026.12.15.08.33.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:33:07 -0800 (PST)
Message-ID: <9710a119-e5d1-45f5-b856-de1e29cfd7ae@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:33:05 +0100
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
Subject: Re: [PATCH] watchdog: qcom: do not modify the platform resource in
 probe
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX3SOK2tQRd0+L
 7HO/n/A6VYYz0g4k8+9P6K1BTODFeYVMbqDL7lRUqJZ8PLRhtdbBUO0fgiIkiE2+tPTlDv7hnqT
 rMjI2/lePMtnCIFi9z7KDFUN8Y4uWQY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX1zI3LpExRyQA
 3NeoEGvUNP07pRSpRVctW/rRIrn9Wzjsd1Ierzx0t4ifh2BEI55Aojm8FvuJSzPra2HnbBzTv1t
 v8SUlQ486uf8NYcjHtaBxF1EICLPUsClnZBxgRup23f/xa9lr6Cee1QYxa1c+UJIvn0D6pcGHuP
 7yXdmYpD7GHFAGOgB9MI6VOAplrgiXWFeb/HfCJvz9F6Pm2VeYx2WfjxRNL8/aGlHwfe6IQ/B7t
 uUXz3rDs0UCccwh3kRzHl3tM6sHkh7ubiAcMAgASYffUoeN45Bnt4uYC3BBIALwzirDTcU7pGX1
 4XD0wNM6befwPGU2Xc3ceEEWOXHpw/2yLKOafry/76JUo+zRNuKfVpvyCKyYmtEfJPCzCLjVphz
 bO+KJP1EKAPW5ZZLF5xNj+GYBmYxmgzPLASrNliueOI96tsL8me6kqJVrqEzQ3gc13+VOLd8xQh
 akRcWWsyT5OQQEWMj7A==
X-Proofpoint-ORIG-GUID: LMyuYFOykNbB7vAnIEcyCj9Vk_YLScpB
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b216bc5 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pz7N0a1z8-a1ACR5OcQA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: LMyuYFOykNbB7vAnIEcyCj9Vk_YLScpB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

On 12/15/26 5:07 PM, Anup Vishwakarma wrote:
> qcom_wdt_probe() adds the "cpu-offset" property to the start and end of
> the platform device's memory resource in place. That resource belongs to
> the platform device and outlives any one probe call, so a second probe
> starts from the already shifted range and adds the offset again: the nth
> probe maps the registers at base + n * cpu-offset, and the driver then
> accesses the wrong address.
> 
> A device is probed again after an unbind and rebind through sysfs, after
> the module is unloaded and loaded again, or if probe fails after the
> resource was changed and the device is bound again. The driver is
> tristate and does not suppress bind attributes. The SoCs whose device
> tree sets cpu-offset and provides the clock the driver needs are
> apq8064, ipq8064 and msm8960.
> 
> Map a local copy of the resource instead, and leave the platform
> resource unchanged. The first probe maps the same range as before.
> 
> Fixes: 0dfd582e026a ("watchdog: qcom: use timer devicetree binding")
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
