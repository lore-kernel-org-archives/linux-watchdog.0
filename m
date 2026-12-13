Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180629;
	b=BLztmmVOWKEHsgVQozS2zgD3xDZ+lTpyWc8p763fo95tamN9J8u7BkaEf0HQUDSI9B9f
	 rPo1wU+LkLPnIx4eI7frRQ+Wy9E+Dru6N7kfOAUsNOAcjjfnZ2wdBGSppzP+iqndyOId2
	 0H/p63Ve1/Dx+RPsKR0ASsHlfAuDN3/wkgvt/y4GO0OhHT12NWH0RYkkU6tc/xoR8kHSM
	 CTlD7zYjl+E12BXYI2E0D358p9bORUBdH2GZJs2a3jAvjw1D+CRa4whvqnqAzWQoY2ykx
	 uzbKTbEDEuKOUjOObmsCd/Rd6u8eO9w42PeQD3ObqBXd7kcsYVXOVojN7QNU6gsNR5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180629;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OkgcURPMfKKesoEiFLxNTHk1iu5hfCtJZEHJqPzuCCY=;
	b=x6qbc0Sb77AO8TzBSdWxuIk4eOXcAi1krbHoWJn1VVkB7A7gfG+koWCkoMb6jz383Xeq
	 SJ6gGJDkDLrEgVjRnRjpo72aOoBqKKtJfIRdJdJfF2slc0YmGSnqGm6acSBoTADmjl4eM
	 1LlzLchHpgxm0uA1OGWaCbPxfQ4/Rkdyi9Aq7WLvyZ08Db7bUAB6mox68mxWjInukZMJI
	 rCn345Tymsq7oTiCrLSkBx0gokZ7cEj0vc/JLE4c+9eXjaC8NjNtMI1OkQ8+Le7eFsj/T
	 jUNTfpbi3OvjO5QYmxMJftTxCnT1vJeR+BL13G6qGvMvfmTY0spc5YX6WTmGOKd+2VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDw739Ye;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7AE606A685;
	Sun, 13 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDw739Ye
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180629;
	b=sPUOunQNTrUmL9REHNugFDf0m3AkFBJydSZkN5I7eCAkOl5Vg2IPmvE9CXp2VTC/iX1y
	 UgByEV6jQx56bW5cMaFbKTfarrxq0Gj8Mn7eYRZVqp8Cy298k3ZMWaELCRmdn1pFiVosM
	 hnePBYhHSgASEWHsMzS0wURrG7up9H63JMvFdTSRL7GXxvcSP9R1VdOuBZ5DRVCR9tt1t
	 +SpAvxw+05y/VNXdPZYnTTGHlCJcDamgkRR2eqIwahSGKrxOHat1eKk7ZAf7D1nenDEyB
	 U5VSIGJKKsIa3NrZ8hSk6JXlh8OZMgwlZCAOcoYP87hVuaA38n4GY3eLkLnwX9D2uVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180629;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OkgcURPMfKKesoEiFLxNTHk1iu5hfCtJZEHJqPzuCCY=;
	b=LxcyU85p4yTkUPSVCW7P+Q2C29Qiuz1SEhbokykpmpxY8HDRnkQ9Pry704tjcNit3O0d
	 UEbpFQvod/Esqh/EsEXme29SEFZ2LWxf8BON36l+XhTD+DHlaO2byZd1IcWNqSNNvahle
	 mHgBRScN1AGVXxP+2by0u6r8jAPu0xRLF++EhHy3aca1+OEXSnx0rfnbgEN7aMetDDktP
	 cUAbzkn5kMznLAxl+ydFQd6ioP4WWtrYOycFeyOVZ0YbWn0G+bxJB1afFSV4zXlL9mDni
	 isVKe23iiywGDhpJjgOTXLVL0YhJTtTAaL4xeJe5krlesdGV4ZnKxrTQZuuJtlxRHqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAA581F01563;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180629;
	bh=OkgcURPMfKKesoEiFLxNTHk1iu5hfCtJZEHJqPzuCCY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SDw739YefPTEdqm4aFQ2aUyp3wu7E9gTpg6UND8HFqu5KvBxHsJrvIReHIojQElMu
	 TmZ3VTQFdLzu4vc2nksXUbarszxTgEC2gPV/U9ymziziB1A9QCvDdKTKwy83KNEnX/
	 IYndY/6PejrXjQuUqNserRsS23OcLRD5ctvY+pHSaD8akNwt/EB6xKxBkrXM8v2B1E
	 8IoJ6baJUbygeFKNu7Ai3fRyb+gSZ0WdsCckUljRetCJr7si3w1VaYa8zBWqso1aH4
	 gtfTTQCsHe/hvSzi13F+OaWD9bJzzJMyu/1VD09Nl5Sp/V/q0Iou4bbypuUljW3EMJ
	 8rSivNjmyV+Qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B87B5358E;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:28 +0530
Subject: [PATCH v2 2/2] watchdog: mtk_wdt: Add MT6983 support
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
Message-Id: <20261213-aries-wdt-v2-2-8c7bb9d40275@yahoo.com>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
In-Reply-To: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180626; l=944;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=1HPg3HcBdr6DZBw++lZMum9r87Issj0qyqwaIPrcIA0=;
 b=iMBAj2AkqrXadJAsp9N++MeTMVh/WyMf2OhH/ik30UIDEnNcWhqovcjP6jfoavgFzbBk7VRUD
 3oHJa7YEfyaASFGJdKZmJtT2GnMWKQ0bkz25M5DvKwDG/Y8ufzcjp49
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the MT6983 (Dimensity 9000) watchdog. Its TOPRGU resets are not
described, so like for the MT6895, no reset controller is registered.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/watchdog/mtk_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 45d56e8b5ef0..a2c9df202583 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -658,6 +658,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6797-wdt", .data = &mt6797_data },
 	{ .compatible = "mediatek,mt6833-wdt" },
 	{ .compatible = "mediatek,mt6895-wdt" },
+	{ .compatible = "mediatek,mt6983-wdt" },
 	{ .compatible = "mediatek,mt7629-wdt", .data = &mt7629_data },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-wdt", .data = &mt7988_data },

-- 
2.56.1


