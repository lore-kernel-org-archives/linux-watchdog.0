Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350863;
	b=URFiFV2Ptm7/UPnaWXS77Q6jwp9yI6N7S1KQ2fF9twCm4isplkjLKyoHF2D8wDYpAXjj
	 0NKebDBcE6TB8iXBE9DQjhiY71lIWYUF9/zTIM/JJNt4Tc6Fuq8UhZwwyfq+kZzNaEen0
	 urhPWJi9DL93Wv8ECeCt4tqmPg6ykBixskEmWCycPcCWM5jmihi4K07YtJrXKUV1+ZUb2
	 nOWKpDd9j6JN/A2qFSHg0BCqtOxNDRJafzD/91N6lVbJRIMThMoKx119uDezPYsaSRp90
	 RRNPC2qvV5DW92YVvzDfkbh3CpTN2GvWkUvYW68Mm4zkkH0HZecH6jnlLxBb2ExxaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RXIlkKSZNYN3+Y26Lu4nhtUUQTX6raWMFdqMGSnStAE=;
	b=UqbAh7WBoSeDeL9221F2fhwX3Xl2D0jCt57z2SkqYmROAzUc+V9xlmwlqkj/2l6nyttu
	 VHO0YI5MLmS5HGX9LFugWyCkKLlZPYvL36S4zZt8HYVK3WNUCcIdL0f9hrSTyX3HchfUX
	 ewf9a6LI4Gx2nngcjaRRrYe1KXdYRqdw8pwp1LBqNMTDgKup6wDuXxc3ymS3vC0xTUveR
	 uxk5Gl0GiLr4T+cqQ2mtqb9jkJvOmyyJ6Kqrpa5QP67SPBsMc9PukthsPtMKCEoKKI9rZ
	 cyGLJYgBz6qRxlSTPFx8U9KUJxcCPb4pb8rKxHTGBbVhKNCvuai6z8TzTU4sOYHTUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPtpPE3D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eE3Du8yD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9FB606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPtpPE3D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eE3Du8yD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFt3x3743995
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RXIlkKSZNYN3+Y26Lu4nht
	UUQTX6raWMFdqMGSnStAE=; b=oPtpPE3DIp/qelQHKCAaaZ7GbuNvX0wxVCaC5F
	OqLk4J5k0xeUfdsVrLMKEHTF7nhcPMrOUvLt5Su1MtTCWqFbEfO3ZbNnRZDhXukp
	9iMsSTeaSWeoJVfg7yhrIqynG6IdXlqo8WxJE+yydzF3GflpQ4Uynt1HFoU96r39
	i61DR9MSjTT/KPRZjDecqLHixXrzv5PbRq+SLEkZQkIjsG1By62c3KtZ8t7KXVLR
	NbuKrZpIuhbooaVE00oMjN+5nIHYhXjEq0J5I4uHAcxda7Kn55pYNCbam80/oTC5
	5EUj4u+1UVo7fjR89wZopp4Y1vJ8Eq/tn0mqtjk3LXPTWXmA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4825a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:07:42 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so657915a12.3
        for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 08:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350862; x=1797955662; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RXIlkKSZNYN3+Y26Lu4nhtUUQTX6raWMFdqMGSnStAE=;
        b=eE3Du8yDd+RLqUGNg+E2NqyWdJ+Vf8BF9Gi0flZ6lzbmJ7Zm+NvL/BMGK1ZF3aaSNJ
         epK8ZmpA2iMvbdJz0hnicxkpDnPEKWd63DpAegH9hVISfgY3T2/yDdodF235PUhlzHa8
         IvXUfrSe7KAlWYCvFyRgWlCF3eXsoUX61Zip5KR6FbbBbb1+nQzC4cqcbkaFS1XemaV/
         GD0LLghH+cYRz18D7ZSuGaHo5o2Lh3Za9qtjgHzTGrV5qYBrhq/JIkCCKHVQbWkgaenu
         8QE1dqHWMYByhyfKPk0kUIL+5dSMPFb6DT+S7kxqspPGqC2S4gFK3HD8bKohE/TY9N0m
         HNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350862; x=1797955662;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RXIlkKSZNYN3+Y26Lu4nhtUUQTX6raWMFdqMGSnStAE=;
        b=qgckawfdQTky51YhHM44sJN3S1HiARlI796WnHDT9rc1oMFPwknR5qc4Zho6U5W0cK
         Xm4JaYxsThY8T41J2bdZEMyXTsVij4ad1vZzvKKtfdHeXfPPjWidhsAhRSUBvtC71LoG
         iosCnXLWs0Ge1G2hbigA52u+neXBK+/L1oFuyQOJ5qNJvORGr0esPYTUwPZV9lbflseC
         PwOWgH+iIgnzK0GVFqaWzzpHv4smhRKPv3H8xLMpX4Iv2rFhQx9lnJKm7CtB9gvEZs3f
         qNOEbEGZ4mhCM3aQXbyP+7UimLowmJXkrIhuL1ziWofLjkFjBdCvKlgX3kxEEEYweIS7
         Y8PQ==
X-Forwarded-Encrypted: i=1; AL+hErEUS94j9IH+SERYT4dVmtXOiBlA8kcFdz6L6t78L5idnSbuelE1jxMQcIe0W9IWfSS9NSuvnjwYWt52rpyF/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdSg6A6hICNU/lxWi/e1+4q+VNNkKk6+AChHjbb72geuUD2dlH
	+qC+1ec+fHcZxyvphgj4ZFBKt48TNrqnv2mQufg4/D+9TEcPvHhSxguKGdr8p6XEvDkyLysMCOD
	Cpqz5Jn9bI2L9EPo7YHP/9DsnWqLVqOUBo9sKepreKylDSUYn+l42TaEJoeOlNskGvJrm+YlMlT
	eksA==
X-Gm-Gg: AZFdTZfyBscjcDpZ8KElgM7Pz/bPPAaCv6mY6IZGj+YL+ZOKbJoUuTg5EQva5HtKsKU
	fH9ICv2Kkx4BvkrD/VzqZ00hqCA/imcuW/8NrPl4VSHMM11Z7e1Q2WqLzqFYdnH5h8YDr79RXdw
	zzxU0twoHRuPeoak7qvLOArbspP/V+Ze7Sa8tS2ita3nJLVEZYEixKM2ttpk91JN/yb4xJSjSs9
	OjVysn6eoIMTJxXecG5hy1BYFyLANtJEnd/MuzNjp7Ta0mivaChmNRH1lMBg6GULLsJAdgBYJ8k
	eBS2BxZiKdR7LeJbfXQudjFr7/qZKgzBpg+vYByU0Faf4aMh2vBcyy5kLVem2lqjktsMcnHCz5U
	av6h1Xm+2fRGR/K/PxMKZr9BFgFsz7RGQz8f1xxt9gKWTSuk6S8zzH+nHAWn+5OwSe5cbAhUjJb
	kOpb1IWKbIXZ+HXoE5pBb5ww==
X-Received: by 2002:a05:6a21:6104:b0:3e2:7284:ed2 with SMTP id adf61e73a8af0-4234121c26bmr9181869637.28.1797350861653;
        Tue, 15 Dec 2026 08:07:41 -0800 (PST)
X-Received: by 2002:a05:6a21:6104:b0:3e2:7284:ed2 with SMTP id adf61e73a8af0-4234121c26bmr9181832637.28.1797350861006;
        Tue, 15 Dec 2026 08:07:41 -0800 (PST)
Received: from hu-anupvish-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8454bc9sm2185029a12.20.2026.12.15.08.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:07:40 -0800 (PST)
From: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 21:37:37 +0530
Subject: [PATCH] watchdog: qcom: do not modify the platform resource in
 probe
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMhlIWsC/yXMQQqDMBBA0avIrA2YaRrQqxSRJk50XKhkoi2Id
 ze2y7f4/wChyCTQFAdE2ll4mTN0WYAf3/NAivtswAqtRv1UzqhPnzq/bt0SglBS5mGdtzUiGQe
 5WyMF/v6er/Zv2dxEPt0jOM8LH696B3UAAAA=
X-Change-ID: 20261215-b4-wdt_cpu_offset-436bc6922e4b
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
        Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2165ce cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Nw_vzxhSaeFNrPUVaxgA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX+1c0qWExclJz
 0Ad6Kw4i+pTALIMFZw5EpuMw9/Vr3sYoN3YK253A1+7WnTm6ggReDLkJ7Fv0BbG8lPb5lhxNOlu
 YVds9t0fh2ACtV9nDtXK9LT2+Tmwg88=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX/pPXVuBC1HuW
 DU+MaHj+ikXUllkNSzxrCP/oiQN3JyzljGypKvb3SpV2yzRkZ1LI0hrFMCOAECpzzF/5VEEfa2X
 okTWtFWIvSBb5hmnPFxnuivZeSmJ1j6VNpGkkjpO2kuCFfBT+jyyOAMWmY09vqofE0O6UHPDDwi
 dInx5PqahoFT63hpT9e9MjewWvus8TW4dJfTyAabKeEN8WZMqh9ddrWF6aey+jzoPvVl65Sz8HI
 e9VRXQf1nHm1o2eLfhGOhpoQGFLdmzJ5L5srZD2E9wtVFu9qxW1S+RZQxtE39/Z2/CRhDvawhtb
 T58vudSYoBKNrRx1Ec2Mxh+V46Bb12pzT37vyzEHmF+wNV98flDvmUUquDYciPIL9NiwxuhJkVT
 G12DM9HEO2OHejKemh8brZ0qOICs/Q==
X-Proofpoint-ORIG-GUID: OVgIEOSAZ55Ucyujm5vS67AZTHCqYvqR
X-Proofpoint-GUID: OVgIEOSAZ55Ucyujm5vS67AZTHCqYvqR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150064

qcom_wdt_probe() adds the "cpu-offset" property to the start and end of
the platform device's memory resource in place. That resource belongs to
the platform device and outlives any one probe call, so a second probe
starts from the already shifted range and adds the offset again: the nth
probe maps the registers at base + n * cpu-offset, and the driver then
accesses the wrong address.

A device is probed again after an unbind and rebind through sysfs, after
the module is unloaded and loaded again, or if probe fails after the
resource was changed and the device is bound again. The driver is
tristate and does not suppress bind attributes. The SoCs whose device
tree sets cpu-offset and provides the clock the driver needs are
apq8064, ipq8064 and msm8960.

Map a local copy of the resource instead, and leave the platform
resource unchanged. The first probe maps the same range as before.

Fixes: 0dfd582e026a ("watchdog: qcom: use timer devicetree binding")
Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
---
 drivers/watchdog/qcom-wdt.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index f26b66401ec5..c9ad2e135b9e 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -265,6 +265,7 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct qcom_wdt *wdt;
 	struct resource *res;
+	struct resource cpu_res;
 	struct device_node *np = dev->of_node;
 	const struct qcom_wdt_match_data *data;
 	u32 percpu_offset;
@@ -289,10 +290,12 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	if (of_property_read_u32(np, "cpu-offset", &percpu_offset))
 		percpu_offset = 0;
 
-	res->start += percpu_offset;
-	res->end += percpu_offset;
+	/* Do not modify the platform resource: probe can run again */
+	cpu_res = *res;
+	cpu_res.start += percpu_offset;
+	cpu_res.end += percpu_offset;
 
-	wdt->base = devm_ioremap_resource(dev, res);
+	wdt->base = devm_ioremap_resource(dev, &cpu_res);
 	if (IS_ERR(wdt->base))
 		return PTR_ERR(wdt->base);
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-b4-wdt_cpu_offset-436bc6922e4b

Best regards,
--  
Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>

