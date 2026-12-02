Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207913;
	b=KiphbMqCZ1m8M279SwfoQfc/OEgc85B1QQXv6uzdqZfxAuuHqjXDV2muw6Rmbq7oxQqX
	 tNOMr/gpw95n5FBYwDMetSjObUtHpJPEFczaAIDBO6FK3tJUWgI7oJA37H1p2OsrD5r9h
	 gs7ykzOI30/muxjYpcuQQqI8gE5LMPx3VmvRXcmlqXvHwZ5My1qapPmIP4F3BsL2HH/dd
	 R2lM+mgaqkhN0M60IsDYWsDccaJzdrPxXPjWr47liSU8DW9qey3+Rnq+w0fitfj00Wy1j
	 vsPk93femnd6S/BWSLsSSCK37SQeeFWCT7a04XxsbIDBXPzfeQCu9FiY6RvNEIaV+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0qQPmYuOADxrUOwZYlmdQ79UNmTHJO2jFRgZlam8zGY=;
	b=UwpVrDrjnESWhZ3c5FD5/LzrDmo4zINUEMOs+SoNFKLXlRGpqpQnrQMHISu4Ipe/1URx
	 bEbnqrBjKCZMmTR5rgYJXnij9pCo+xxj6dQMxGMtBk0HlsvJuD8i0exNrXdaO6nmZ9whS
	 +tox1XMDMGomU/GzOrNX7yzJg4wcBEhQlXovhVwj3yfgjnxmtnUHbjkCoA3ObQZGYf09v
	 4wM6vh6MFzfQEIy+K2AJSEp12nsoM4C92/HnMpxF2Uc5GdDVFYLZFLO5W46f0rc5c/3Hw
	 y/rGO7bkedTpnbtaJ+r1NIhfCp9iF7pTuygintDLaS2RbMSOwRILGUSiKGK9x0/OJaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMYwqk1E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X+SSfpV3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088AD606A335
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 10:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088AD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMYwqk1E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X+SSfpV3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRcg4111179
	for <linux-watchdog@vger.kernel.org>; Wed, 2 Dec 2026 10:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0qQPmYuOADxrUOwZYlmdQ7
	9UNmTHJO2jFRgZlam8zGY=; b=AMYwqk1E7OIccHmdvGxA5ML/IIx3mFVg/xxg3a
	t3BK2YIX71bG7h6yQTExZEd4JlZVJy3mRb7Fi84VynANAmbtbqe8qhiWZwHSf1BT
	rnzfj8DfRWSi/MDTIdRAF1RTdIrGtlriHruxzPQLyBJEZ3U5ep1YrCkXg9Htmn4q
	u+5k4TPxF2EtUl1YEtbCOlPZqTG3U+Oob8sM7ySIKSf4YhcwqktbIFVUCFb1dt8T
	YXjd4GL7i27oqx9EsdPSZz354/W3ffu4JtIwdvAdCB8OEZD8DpWkRUNJYoczvoNi
	nALkWT6STC4mAHLcg1St+JIpBfV2H6ViEI9/JBD6Pth9tx8w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkvj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-watchdog@vger.kernel.org>; Wed, 02 Dec 2026 10:38:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso15133003eec.1
        for <linux-watchdog@vger.kernel.org>; Wed, 02 Dec 2026 02:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207912; x=1796812712; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0qQPmYuOADxrUOwZYlmdQ79UNmTHJO2jFRgZlam8zGY=;
        b=X+SSfpV301GP9EaD9jrfZBkjk0FaEN5tU/LzdzaBmVpIwBflDjLIB3Reyk+GtyF+Q7
         eb+m4gfKzztK/iguyCBKckL3LB3jFFD0Fu0I7Z146m2ZjGgfZJA9FQ/GccN2BdVK9NxP
         WGApwy+FV6ZOcbXVSUnSVLSTKN6AbTp2EhQUoKdrot4QEL8I/1kbTQwiOtD3/eIq+yqu
         BLcy7Hch119ORMUJKrqDeHtV7FSTn1+DkwgAkQNBnv7q5yO3vyD3AOa4l1uLOB9oCqOL
         VGVxMi+Lr+NkQcyheYjk4lTueBtq2VZKiVhQfdJm9q0XXZ2TRiKdWvxqOMygiie/atv5
         FA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207912; x=1796812712;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0qQPmYuOADxrUOwZYlmdQ79UNmTHJO2jFRgZlam8zGY=;
        b=0Fo9yo473DiBfuvBSMBYOKASJgdNP3fV0pakeRRMowpNWBB45zEhYieMkN94Em/880
         xrYj9+obT/9CXWfxos1lmriJKC3S3v7jUDbWrIYOiUO6GBKi9x3PAwc+i6fRPt+dtxcP
         sppCM6gyb9mL9QZNEWjwELOkI7JEYZ8AdPdp7OFUpZrpbRNmDuysQ5FIO9M1/UkXMRoG
         632oCYDTHs3psj15RjY+MiNjRVvhD7XOXkZm3l/dIxWPUomK4bwsAhAVYp2uiHJ4PjBT
         51kjWGKhfkkl6GqtlH/JYTvmDMkMwDgNuOoaLs+BUxRcLduIi51lY3E6iu09kuMD2wh7
         K1qA==
X-Forwarded-Encrypted: i=1; AL+hErHnHjZ0BX+mYtYGtmnuMknSN8XvCOtBO7l5maqiDTwBosM+qWe1FCRElvET3Rcwu6e/nppe9UA3Cfw74as7qg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+t9ZQUR8i5U831Eb89YXcWs/qqbdBarvlOd6M7io7X3lvLIbyf
	U+hgqsjDwtaKg68JQJs7SHavc5wktN3j5oSnuGPCBSSjfPM6BpXlkZZvrExjUplXr71Be2lFy1z
	hAWgLpAV2FNnY5OraTFAf5v+kPQD3mEdXfxBxQnhSFBLA5ei5/ALdSb/H6qQsFr88oT+Wx5O4CQ
	DOxg==
X-Gm-Gg: AZFdTZfJ8YqRtTsxuO+XOISi7nKK6xUWP9SCQKkGPGOxgztrNWnDh4fTQj/rTYHyd8t
	07Qp5eL9uhjPFCsYeUBoQQe3m8o4LpDfVafDAhcSmaFvwcPl8AIB1GpYKlvtZraZAnL81h+kwe4
	8n/rnOwgNbHvL+T6gKtvChkwixUtT16jL9lHGew+WtiM17Y0xKG0dfIgL8nPpUGNDzZyR3DMZXg
	LbecbNDbW5hM4K52FMMr1cYj4vsAiCMRRfm2VHD603Bwhz5h2ttCWS7D3bo7o0zk8BjLHO2wpPs
	ly6GXUF6TUSJKpVllgbz2D3XzhKPhRAszacXFyt1sx0TENQ3mHDIEnKVJDZwUvfrK6ehUam7dDC
	m3ZNzjGZqA8hWRqzS7KoWk6vYhAXQlofbIEvwBMHWvMEI/5l/yNJgNweid2JqLjmids4JyB14ex
	Zm0O52UC40Qy7vg4r51QtxdBdeTmVP+KJChpo7RllB9RYzjdNK599PVC4pvGPMjePHlXJsh+WWO
	jjD//a3fvg=
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr38449050eec.9.1796207911439;
        Wed, 02 Dec 2026 02:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr38449020eec.9.1796207910914;
        Wed, 02 Dec 2026 02:38:30 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm131322296eec.21.2026.12.02.02.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:38:30 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:08:08 +0530
Subject: [PATCH] watchdog: qcom: Trigger the watchdog bite on panic for IPQ
 SoCs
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
Message-Id: <20261202-ipq_wdt_reset-v1-1-30097dfb735c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA/1D2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3cyCwvjylJL4otTi1BLd5CRzA8vUFGNTY8s0JaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaANUSSmdxAAAA
X-Change-ID: 20261130-ipq_wdt_reset-cb709ed3539f
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX2CPUkc6iYwtr
 IhnXzk+rYKZiEYODU7GdbcpgjNUj+olxCO3hAPqgBPhQwjgvlBZgHjbu/f/+J4VFw97Cq4Lfvhx
 UKpBkMve2+uyVI2bp1dcF7qyCQpd0wh3qPSmJOdK3mCAaJwWTBxoY+sJVBBt2ZTVT8xXYim+tHh
 A7TldnfsKzuZKvC5acSYQwub+vPZ+16k7/mCAGNkneJIXoGxmpq9Kut1nOf2bzhmCyiSnlqUluD
 yn5+bMBFSluN/P9Of0hRRakiBtX7icLNc/YbPTBXdUzitQUE18wAz5jhb6zFztX5c2ESiXwTmIl
 CtMzaWpXcuK9wpMpCEatCqWCpiESwohtrbyBOvNtSPPC0FyIuKFWGlh1J0CbAkadSYYeZGXWmX+
 0PtVMZAvu80PnsBfZLoC/ZLdK64cEQscy+8em0d4A9S+WFi7DTLEZ11xZ0u4I767o0xLyj3nySe
 vxrXiWeWAeWufrdz9TQ==
X-Proofpoint-ORIG-GUID: inUyOW9GN-Yd9e5MBUrmhp-94pCoSCLj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX7l03ckC89tuR
 86TynRGZgKjJQghSYxtJ2Qt/mhy8U1i6diDwQpeJZxikUrYpDnDmla0T8QmGEH+KsM4oKMsopNb
 Uho0x6Ujm64s0LSvBSqWgomRnjS2qh0=
X-Proofpoint-GUID: inUyOW9GN-Yd9e5MBUrmhp-94pCoSCLj
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff528 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=FJw_GP7n30f3BJNM8ysA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

On IPQ5424, IPQ5210 and IPQ9650, the secure firmware collects the CPU
context only in the non-secure watchdog bite flow. Today the watchdog
restart handler is registered with priority 0, the lowest, so it runs
only after the PSCI restart handler (129). So on panic, the system always
resets through PSCI SYSTEM_RESET and the CPU context is lost.

For these SoCs, register the restart handler with the highest priority
(255), so that it gets executed before the PSCI restart handler, and
trigger the watchdog bite only when a panic is in progress. Regular
reboots return early from the handler and continue to the PSCI restart
handler, as before. The watchdog is no longer used as a fallback if the
PSCI reset fails, which is not expected on these SoCs.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/watchdog/qcom-wdt.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 289e79d8943e..f26b66401ec5 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/panic.h>
 #include <linux/platform_device.h>
 #include <linux/watchdog.h>
 
@@ -45,6 +46,7 @@ struct qcom_wdt_match_data {
 	u32 max_tick_count;
 	u32 wdt_reason_val;
 	u32 powerunder_reason_val;
+	bool bite_on_panic;
 };
 
 struct qcom_wdt {
@@ -52,6 +54,7 @@ struct qcom_wdt {
 	unsigned long		rate;
 	void __iomem		*base;
 	const u32		*layout;
+	bool			bite_on_panic;
 };
 
 static void __iomem *wdt_addr(struct qcom_wdt *wdt, enum wdt_reg reg)
@@ -123,6 +126,9 @@ static int qcom_wdt_restart(struct watchdog_device *wdd, unsigned long action,
 	struct qcom_wdt *wdt = to_qcom_wdt(wdd);
 	u32 timeout;
 
+	if (wdt->bite_on_panic && !panic_in_progress())
+		return 0;
+
 	/*
 	 * Trigger watchdog bite:
 	 *    Setup BITE_TIME to be 128ms, and enable WDT.
@@ -186,12 +192,20 @@ static const struct qcom_wdt_match_data match_data_apcs_tmr = {
 	.max_tick_count = 0x10000000U,
 };
 
+static const struct qcom_wdt_match_data match_data_ipq5210 = {
+	.offset = reg_offset_data_kpss,
+	.pretimeout = true,
+	.max_tick_count = 0xFFFFFU,
+	.bite_on_panic = true,
+};
+
 static const struct qcom_wdt_match_data match_data_ipq5424 = {
 	.offset = reg_offset_data_kpss,
 	.pretimeout = true,
 	.max_tick_count = 0xFFFFFU,
 	.wdt_reason_val = 5,
 	.powerunder_reason_val = 1,
+	.bite_on_panic = true,
 };
 
 static const struct qcom_wdt_match_data match_data_ipq9574 = {
@@ -326,6 +340,7 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	wdt->wdd.max_timeout = data->max_tick_count / wdt->rate;
 	wdt->wdd.parent = dev;
 	wdt->layout = data->offset;
+	wdt->bite_on_panic = data->bite_on_panic;
 
 	ret = qcom_wdt_get_bootstatus(dev, wdt, data);
 	if (ret)
@@ -350,6 +365,15 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
 	}
 
+	/*
+	 * On some IPQ SoCs, the system is restarted via the watchdog bite on
+	 * panic instead of PSCI to collect the CPU context. Register the
+	 * restart handler with the highest priority so that it runs ahead of
+	 * the PSCI restart handler.
+	 */
+	if (wdt->bite_on_panic)
+		watchdog_set_restart_priority(&wdt->wdd, 255);
+
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
 		return ret;
@@ -383,9 +407,11 @@ static const struct dev_pm_ops qcom_wdt_pm_ops = {
 };
 
 static const struct of_device_id qcom_wdt_of_table[] = {
+	{ .compatible = "qcom,apss-wdt-ipq5210", .data = &match_data_ipq5210 },
 	{ .compatible = "qcom,apss-wdt-ipq5332", .data = &match_data_ipq9574 },
 	{ .compatible = "qcom,apss-wdt-ipq5424", .data = &match_data_ipq5424 },
 	{ .compatible = "qcom,apss-wdt-ipq9574", .data = &match_data_ipq9574 },
+	{ .compatible = "qcom,apss-wdt-ipq9650", .data = &match_data_ipq5210 },
 	{ .compatible = "qcom,kpss-timer", .data = &match_data_apcs_tmr },
 	{ .compatible = "qcom,scss-timer", .data = &match_data_apcs_tmr },
 	{ .compatible = "qcom,kpss-wdt", .data = &match_data_kpss },

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261130-ipq_wdt_reset-cb709ed3539f

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

