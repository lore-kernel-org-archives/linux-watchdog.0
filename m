Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009819;
	b=DpqQuatg3gike8JM2q/hRtnvuig7VGDzI19M806YO/67QnJ3gliaBlv7E0uyjfP91bkV
	 C2gk8599TxzF0nZmCO1tzzVIgEiQqXfyzQgUejV4FntU6hzBc/a359U5hmc8RCcZQKrHF
	 K/t7SV+1w4ly/DkBsFvgu7+APFLXcZTa1WsWT8F+OQ0PhQaHNBBJBkg5Ue43GzFkLq+Qt
	 t9bedYecSnNAEIWHyz/1ZFKZVruKZlzw1nOB7aEx4SZeqLCvNriV23fhPqOBD2Ljb/DWr
	 /QHSc7CP1C73y/EoXyN5xoQE15JcrZk3cD0ufokSgtZh+h6ns1+AS8gcaiy+gDQjYCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009819;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=+sCi10kfn50phFyqPkYvnRr/rjv9GLkXJZeJfKCv1hM=;
	b=ifAgQinjHf0neLrATqWJeRHaArLQmV1dgr9S5eqTiP5KdAO4atssbp+gwzh6MMq7UpCn
	 kOXTcQFpme3xXuc+deXAk9536Qahb8nXF4ZpFUKMRCIQeA2n/D3PkJtZskfXCwCjDfBo7
	 q+zmXZu/665DwzHqCk2dRi1LoAE0e9Y3HJFkIJrTTQns5vMkunYTyNJ+GnLGZk367YArK
	 wvD75Kd6J4N4bFrXMVFsrTlOFKkU1Iv7nSfzAaAdkeLLtNzLRNPWHvT4NF4MvYhieMfGD
	 WaDBu1bQ1lf1Etu+Z9p5SdNICjO/V6URQfuP/0sly4jTbSMDlppKhV1a3dOQ/+1BSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qACKhQxe;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2465606A689;
	Wed, 23 Dec 2026 07:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2465606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qACKhQxe
X-UUID: e653ddbafe9f11f1a7aecdb2598be72c-20261223
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=+sCi10kfn50phFyqPkYvnRr/rjv9GLkXJZeJfKCv1hM=;
	b=qACKhQxe8YGp0oM8gAYQ1YJ93pO33EK4ZokQG+TzSijwkfL7V2zze+MnY1CHDCQ9rUPfKdFtogVmFNeVA4RwPVpjp+LiiYfxWeSJKY+ZJcclxCsnzFcLPFTKRihuE4NqFqVHkXndIN7LpJQ/6RT3xaEtGmw/y/A+mDsWzhzktno=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:7154961e-d7c8-4c26-a656-8608b17c74f8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:895fca38-fd43-420b-8d3b-9ffa86b11dda,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e653ddbafe9f11f1a7aecdb2598be72c-20261223
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 136756699; Wed, 23 Dec 2026 15:10:14 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 15:10:12 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 23 Dec 2026 15:10:10 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
	<linux@roeck-us.net>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Philipp
 Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <linux-watchdog@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mediatek@lists.infradead.org>, Sam Shih <sam.shih@mediatek.com>, Ryder
 Lee <ryder.lee@mediatek.com>
Subject: [PATCH v2 2/2] dt-bindings: watchdog: add MT7629 TOPRGU resets
Date: Tue, 22 Dec 2026 23:09:55 -0800
Message-ID: <b23e1be5668180e06eb9e769328f2e7a64c440ea.1798009238.git.ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
References: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

Add the software reset lines of the MT7629 TOPRGU (watchdog), including
the connsys (WiFi) and connsys MCU resets.

Currently mt7629 falls back to mt6589-wdt as its watchdog compatible,
which limits TOPRGU reset IDs to 0~11 (nr_resets = 12). 

Update the mtk-wdt binding to add a dedicated compatible for mt7629 and
add the IDs that can be used in device trees to identify subsystem resets.

Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
changes since v2 - Updated mediatek,mtk-wdt.yaml and included patch 1/2
in this series to avoid confusion when reviewers evaluate them separately.
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml   | 2 +-
 include/dt-bindings/reset/mt7629-resets.h                | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index f9b725592c27..4ca1c0b9dd5f 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -24,6 +24,7 @@ properties:
           - mediatek,mt6589-wdt
           - mediatek,mt6735-wdt
           - mediatek,mt6795-wdt
+          - mediatek,mt7629-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8167-wdt
@@ -40,7 +41,6 @@ properties:
               - mediatek,mt6797-wdt
               - mediatek,mt7622-wdt
               - mediatek,mt7623-wdt
-              - mediatek,mt7629-wdt
               - mediatek,mt8127-wdt
               - mediatek,mt8173-wdt
               - mediatek,mt8188-wdt
diff --git a/include/dt-bindings/reset/mt7629-resets.h b/include/dt-bindings/reset/mt7629-resets.h
index 6bb85734f68d..828919eee298 100644
--- a/include/dt-bindings/reset/mt7629-resets.h
+++ b/include/dt-bindings/reset/mt7629-resets.h
@@ -53,6 +53,15 @@
 #define MT7629_PCIE0_USER_RST			30
 #define MT7629_PCIE0_PIPE_RST			31
 
+/* TOPRGU resets */
+#define MT7629_TOPRGU_INFRA_SW_RST		0
+#define MT7629_TOPRGU_ETHDMA_SW_RST		1
+#define MT7629_TOPRGU_DDRPHY_SW_RST		6
+#define MT7629_TOPRGU_INFRA_AO_SW_RST		8
+#define MT7629_TOPRGU_CONN_SW_RST		9
+#define MT7629_TOPRGU_APMIXED_SW_RST		10
+#define MT7629_TOPRGU_CONN_MCU_SW_RST		12
+
 /* SSUSB Subsystem resets */
 #define MT7629_SSUSB_PHY_PWR_RST		3
 #define MT7629_SSUSB_MAC_PWR_RST		4
-- 
2.45.2

