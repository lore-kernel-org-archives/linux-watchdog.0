Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009820;
	b=PTYg3pinA0McGBMasfNjLudeJxYsBwI4fudene+z+dhTKTb3Z0u3IXN/hDL5MQhDjuMC
	 0o92aXzpP9z8nEvxWXMORUze9KGxtjHjV0q/nTPmszKn9p3/EpA3D7UX3PrifCx0ZIQqv
	 9j0MGwED5idnckoLlcF3Kixbiymm56UgFF1caXrNbkLRscfmiJieAu169WUfLwbjdlR7q
	 q9kAevRMhI/QgONGtD5NFA2E4vd67eUxxXbIPktBbcKp/S7etRi0gHhzscwJAmYJenWYv
	 gQeqWWah66GCU6TYnp9keSoQfSbra9Qvj3UHa6JDdibz2kVHMOfQtX+pdC4jiKpxkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009820;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=AQN9WvdYdLvM6wZGpxzGblzojUcltqq1Apb8ynb1EL8=;
	b=Dm6qWJQOWeDKbk4lbia6BHxaaLmmU2DWs8ElBbmW2PmLmd69YM8K8iQ0Z/fqJ/aww/6T
	 8+e9N9f/7dX+DpxUUsB2ffUjwYIhywZZcrZWAKAgDuTa8Nn7KjVEE67N83hnZ4yu6g/7x
	 DVrzQZ0XT/lTm3WxxUDVeAYzTayCBRc9fMGDVOSbtE0EjKDQaFdTP7xJb882KzYdPtRpI
	 C9BMwpIUTjp3ifqSwDHiUFG1z2SJopY/HkRFgZ3riOGj/lwCNkL+3k74gdAOPDLtThjCP
	 LkRYDXD9t215HIzRx85fq0k9WLnY8X8/SeGhnV7khCoq6xBSdtpzL/RMIMlZ5ycKg/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=fBXmP9jE;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F29606A68C;
	Wed, 23 Dec 2026 07:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F29606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=fBXmP9jE
X-UUID: e3a8e22cfe9f11f1b9cf3d4034dccee2-20261223
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=AQN9WvdYdLvM6wZGpxzGblzojUcltqq1Apb8ynb1EL8=;
	b=fBXmP9jEPcxq8+cYlEUlsA61VKt0O3ayVZ5aGQbJWbvAi/JPDQrUf1Y5XnuNPs+oDG9+Ci5563Cq1oCtAH6PPsz/iYOJbGMJH8EriLizl1hMP3J/+Tna8dLUPus17//DhYw3W4J4CZXFKmsr7eOdEFN6ig7zzIxKFFzkVRks55w=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:fe4a5609-5147-49eb-a0da-a2d7ea76322c,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a0ac0c4f-5bb0-4727-b4c6-78fe83f3d537,B
	ulkID:nil,BulkQuantity:0,SF:102|136|160|836|865|888|898,TC:-5,Content:0|15
	|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e3a8e22cfe9f11f1b9cf3d4034dccee2-20261223
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 729164039; Wed, 23 Dec 2026 15:10:09 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 15:10:08 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 23 Dec 2026 15:10:06 +0800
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
Subject: [PATCH v2 1/2] watchdog: mediatek: add MT7629 reset controller support
Date: Tue, 22 Dec 2026 23:09:54 -0800
Message-ID: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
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

The MT7629 TOPRGU has 13 software reset lines, which the WiFi driver
needs to control the connsys. Register them through the reset
controller of the watchdog.

Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
changes since v2: none
---
 drivers/watchdog/mtk_wdt.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index f8602d61a084..a5fac6ae1cb2 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -68,6 +68,7 @@
 #define DRV_NAME		"mtk-wdt"
 #define DRV_VERSION		"1.0"
 
+#define MT7629_TOPRGU_SW_RST_NUM	13
 #define MT6589_TOPRGU_SW_RST_NUM	12
 #define MT7988_TOPRGU_SW_RST_NUM	24
 
@@ -108,6 +109,10 @@ static const struct mtk_wdt_data mt6795_data = {
 	.toprgu_sw_rst_num = MT6795_TOPRGU_SW_RST_NUM,
 };
 
+static const struct mtk_wdt_data mt7629_data = {
+	.toprgu_sw_rst_num = MT7629_TOPRGU_SW_RST_NUM,
+};
+
 static const struct mtk_wdt_data mt7986_data = {
 	.toprgu_sw_rst_num = MT7986_TOPRGU_SW_RST_NUM,
 };
@@ -597,6 +602,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6589-wdt", .data = &mt6589_data },
 	{ .compatible = "mediatek,mt6735-wdt", .data = &mt6735_data },
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
+	{ .compatible = "mediatek,mt7629-wdt", .data = &mt7629_data },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-wdt", .data = &mt7988_data },
 	{ .compatible = "mediatek,mt8167-wdt", .data = &mt8167_data },
-- 
2.45.2

