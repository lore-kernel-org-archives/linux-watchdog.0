Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032070;
	b=dOqyQ0ecyz7EJQjZ1/ySATPnLjc+j3gdwM/A8DqErRHO6Qf3fJV6dxv5wXbtS2yAaiD6
	 dnFvoLDWnAxM7P9WuUwoaIzeLRTKWAMgCxm7jFx4tnX4Btf2Tcb6+TIvkTX4wQ0gtBjCb
	 mo2wLfoDUtzAbv4MBvp5lpq6FENjSJGb4gENmGtq/JyxHHsuKLT2WOdBqGmbJsTascj4z
	 r1ktTqsvtISyB24sCVf7O/xXMWP6rrKRJaWkVcxa+BzRT08adB3BsnJBjFJpfwdVg7WJ1
	 IGOspldsK9GYRAj4+GtNNP8IiB2X42tWax+/qqwx9CXlLcTIVuArs26gyov03HCY6fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
	b=nSOwup8YuLMWnbuLYODYHUkvSMPVQkSHQIVxO0sOa3eaBlk8Bjs+Udu4/0+y9wc7tzJR
	 85yvjBN8ho6aE9F1Uf/RBlLBkoZJ9JB1dbMRgthzFjP7PW8OTXYzm+Zr0F5xd8xapd/XJ
	 yCPpV6UqK6lFT2hs7n8d9JPcuNrg7QiXSm4YR7BZ4+vk3w1mbn7k44fv64EHJxmFlfj3Z
	 9wzUFhO2FZPow9wbc9Tr9Uh540+Jxs0bstdAvD08vc2Q2i+T+6SQwMmRnM3+NM9tN73FC
	 mqRLuRKJckkcWijG7NgKR7NNVXKLJ14NOjkc+1lbinTX0xlLG8QuMT+iipDiumrEs6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iH7onXC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwf6WDQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3612C606A68F
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 09:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3612C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iH7onXC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwf6WDQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Fc3220039
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 09:47:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zkzpw0FWDTU34WMHESXNTj
	F6g77hYHXw/dRrU/Ak2kQ=; b=iH7onXC1fNRjzvPPc2lTtfkgUP0EWZbMGGTNme
	y1pqZ6Te9oWSdAWRY3GktPXugzlBZX4+8bmj8V548bt6kZFI/hSviD/f0YMqHUJx
	PiwP5qPO2OQ4V+MGoS5F5YhIWFsf8MVkd2nqFXQfRObnxUxlbxuHLITfEXoliZCO
	DIv6VfQ0EkiL45yIbNrbkzOlZKmNquTypys7zTLp5qkQeVuK8CWcrYKzrpwfWYG+
	ZEn60+QQHrJcwg+4XCMPvbcrP7KBitKV2x1HJO9DruZVHC62VQnpvbQ2g4MeExXK
	HNQtAytTBCpPFWEgreKySJ1zvCQSNSxsDDdtveFQPT0+Yl2g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep1g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 09:47:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so72665185a.0
        for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 01:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032063; x=1796636863; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
        b=aGwf6WDQuqS3jXpLG0p/NGXc06od8gfn/jL4we7ZRxa0XysyyMg1TfkjU5OWCJ8ekO
         +7FmVA1upcVq3aDQrxb2QFJ+in/ljyBCZRPF3a7v0s+XrB0w8wqUcI3Hr38XJ4e6ZHve
         vn4/zDPRu+H6iVPzozz0ZZgFwfY3QC+AUZOPtkPxaSzKHiyLrM4R54GbAcgVPmlcbB7C
         vOHcI5LrmuFUfb1HRYMmnp3AvxHtTDWgSt5NxT5tL/TBQN8y37g5u+ZvQEly0NF0KbBV
         xgZkgsLhRJGGv1fm1JU4fmEUidL799c4HI+Nf79B7WMcniEHkCQM+V7/YBGNdE0zUFMB
         18dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032063; x=1796636863;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
        b=iLpPiTT0IyckztSwrcas+0leT6G4bGYaHPyHwdLuE6Vy9JDOSeA5r5/qGv120o3sAO
         u8SvS7CG+N7VMIyj/plqVuRvubKauDwmR2Ys3rtHr83ecRXCGx2vXfYn9WXJnTAVnkIi
         HK03Mu4zTcGZaFiYq2Pjx52ZH0858N50V/FMD+YjtBUw7ePXFeGDr4wBtk7LwIAAMsVX
         Umy7RHKArSwGGWlwktelqDS7HOtJXPUCx+CMfbl+TXZAt3kIzULIY6uqgtNtHycqxNTU
         C+cizvgt9Jzml2jCTB1uYamScrcWueSxP9jysOoc5zP5JsQnqOIp/FzO6YJUEf+2kvLJ
         Nqhg==
X-Forwarded-Encrypted: i=1; AL+hErFQQZ3pmUdLNwjxLOsRgAYnRwtLDzOKil9L2QIMxrEn0v2vofQHJFW/JC8nzCXLBffebKLnr24MubYYVuAQpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9h6hCAIrYbgD8DZAVNbJWJwuMh6KHWd+iNDLbsJUFVIeBQbVVG
	OtsxiqvjJnrEu2Di+8+f+odlUoGWp3wNht23P3q1dfgcKNiOItyg6LRiRrpdBmwmQqRhdWMlei6
	XGkeCepSa4pkOi30xZevsFtY7DgZ7nGNITEnP37mPRmvegsNN6LNUWmDJxmCZ8971gfDInrYi4P
	gJzA==
X-Gm-Gg: AZFdTZfWe2dbfo8KcIrZqbDudC5wJah7Uzg1MBqiR/+sINvS8d/tSpmNN2Oo+Kc8lHa
	1l8CWSN9khh+K6A3T76Y8+oNKcg18FruyFZfLBEoRu9EDs1vBx/VxJFAjAdwzUmKQp9Ryc18/t6
	xdbXsO6dCfIwhvZy9rY7SGw0Fr8P7O0NNv2kOVXjN9B93gjQhDxWUo2+eByp4hR906LmOkdN4ji
	39V7OIvLvWyBY9oQscig9E6i/Jv9f0Qes7rLzHwgCf5Ww4BtTRQk2yJyqGpEmEd0u+FEJTtATyV
	6dwjKtFWB8SSLh3aKFEBsqLg/14ZxJHoWpZZtDkAhEsjCqlgRkh09QWzva6yuJ/qar/zfoAiKKI
	cTESVUHMMu4ncRRB5DC094pvQk8mRxLmsEzENJfrxQAaG34GO2CgraISIgLI5Do3MaXQBy+pA+g
	vSwkkkPBDgTDkzgXPxSvMaT+ZU9O8ST9ixHOqFNEtyVR8yn3If5hahsaaVvc+aY0w=
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id af79cd13be357-949baa151a2mr6328564385a.64.1796032063406;
        Mon, 30 Nov 2026 01:47:43 -0800 (PST)
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id af79cd13be357-949baa151a2mr6328562485a.64.1796032063002;
        Mon, 30 Nov 2026 01:47:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm850814515e9.12.2026.11.30.01.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:47:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:47:35 +0100
Subject: [PATCH] dt-bindings: watchdog: qcom-wdt: document the Seca
 watchdog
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
Message-Id: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADZGDWsC/x3MPQqAMAxA4atIZgv9oQ5eRRxqjG0WlUZUKL27x
 fEb3isglJkExq5AppuFj73B9B1gCnskxWszWG0HY5xWQhjUEy5M6xEV+sV6P2jjCKE1Z6aN3/8
 3zbV+6oBvC18AAAA=
X-Change-ID: 20261130-seca-watchdog-c5b2556013ec
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=1pnHxQrEBNSKtSMrliU3K6kUxBqaNhAPO3zeLOyv37g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDUY9mYJYiYvoL0Wh0iOPLE/BtPOMFmBs4ywMu
 D1wMn7I58eJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw1GPQAKCRAFnS7L/zaE
 w49bEACMAjMFlN7BQ8EDZfx6YsQU1Eb6U+10gNAeA6Jb2Lu465EtzAnIbJ755kjLLgOh3mPpK+b
 XODKGAMgE04Uqwa4lKFlzaQ9cJfDxUBdbBGdKXC+xfsxD7AFKzG6nsS909JO0nuIR7YA6G4Ut+7
 NIw0jhE2ae2PR92iuwOyYJ9tz0hYcCWZEDJZimN2AWdiDkAzvkuXcy8jfuWb4A8E7p5fpJ9kS6I
 3iwJTzk2F1CSk6VioSShoFGX3ciLsa9rYyyHFkpjcyjg9ZpGX+3LawAlAQjRuLx2RQlJJwUXhSS
 FXszZjtW6x/JDhZTPHK0Qty956zHYyNK1dk2GZb7qKXU6wHZpfsBUPBddhtCNV3ShWz1Bcd77nW
 piVWzbPxF1QQXqnjKnFo/MMgiZXB9s8MrWxsHmhQEMFwz6rWAWdcbmEyrYLnpYNtMExUDdFDAsA
 Dq2vQiBG+d1oEyq1xc4Kf5MZRtY871hw3s90kElvfwkI5+iPZtX5cacaQ7Dla8gVpk+Jjs2BAW/
 uBcftqQhfiDL18etuHmNs1jqysCN8pDpnICd4haKCLMPGIfKnYPDx9mdSmORF2gx5xMzOen+uxn
 PvgfeXk8LBc5srCXda+Ml9/tYu4GKExAPrrggOgr3eDw263bYqGb8wR/DhGcXNC2D7tQkPaQZVa
 oyQ3L/oZAy46RiA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: Jq7ab2rfHY5976mHmze8tOMfX0N26VkQ
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d4640 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=TpopLEdKQIWrdsiR3d8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXyejMPtxQJjj7
 jZ/AjS1JNqmypZpL4MjEcLvivhKJz1ccDb8i1SPsQIjbJIadIOQfTh47h1Dk5ngcUkObGN0zgiM
 LsNpP5D25Okd75D94+tIFiYUOs3kZ4ziEnYJN2CVZ+UROya+qVxxAxcSSz9CJN+5hgFrAItcy4c
 J6uMFToxInnRbFBeVjmG4yT0tAXkZ/TB7IHq3YObMBYZfy8VgpSZreIu7xRRsVCaIZw3uLimwjf
 XYDIU2jyq2gsY7j5Gqlu/t4WgRj1smh+7m63shLoUO80L8ON7267BvAFus51gf4s0vL+j7kM0No
 XGErWofWsXi2sY4UhzICsFLvdboJYy6utUcJ6BlvwXyz/nb8qE6yYx8G6WdCN67Re3YiT75KDP6
 wPLFMiQp8SSlzfK9bPP1jYJ8DKgxK+sQDtQ9/ecXxr45SG54s9NkIvTqOm7hZrA71il/bKOosEq
 +Co/7k3jkWH1dpJRVkQ==
X-Proofpoint-GUID: Jq7ab2rfHY5976mHmze8tOMfX0N26VkQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7E6T1GxDjOfd
 Hp6xnH4oKG4ChD95jJos8jkRAKBEr2gdaUcbJPYPe4JaIZhm2482i1RLvNS/E+YbSeRzBPJhbF7
 QqI1UW9WzU3hthXBDIandtzhZfZ6ecc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

Add the compatible for the APSS watchdog on Qualcomm Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml b/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
index 768d8064ea6995c706820aa78b604146606cedfc..c026d516a3ba17c708a93565a17f2d4db98d9a71 100644
--- a/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
@@ -46,6 +46,7 @@ properties:
               - qcom,apss-wdt-sdm845
               - qcom,apss-wdt-sdx55
               - qcom,apss-wdt-sdx65
+              - qcom,apss-wdt-seca
               - qcom,apss-wdt-shikra
               - qcom,apss-wdt-sm6115
               - qcom,apss-wdt-sm6350

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-seca-watchdog-c5b2556013ec

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

