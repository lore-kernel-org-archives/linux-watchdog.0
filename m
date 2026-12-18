Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570144;
	b=yCEiUWZEJ+SJmT+WXqt3KhLmHrkKBU4XTMI3eUTIKkhzP+hyt7SB0P48AV/TzAhwncxl
	 bHNO5sQ2L+JW/cg9quYO6BBwJE9XuUlogRYyfP0uVFNcE5X3WSFD37rQ5wDsdmO2i7zjh
	 4Nk5b8oT3uDhkROD5644XUgEIhdYjXSCSGajTOw4UC/Nmg5mdUDF/Oi9fOjNngdNzJshN
	 hANhyTR3KKd7Ji0OvTtTQn/PqUzG+DoxPpgCLEMUjKWJ7P8U+Y47z8d/ohutgr16bUd5E
	 ODK3JU5m7txnWFC/cCtD4xsZYUO99l5lWe+7yaVKpM2WV+9/nQbyvOrnEi5nFobxLtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570144;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l3EUPsP8bS7nSUU+ZJ6XdnPhKAzIorVWdT34titxkkk=;
	b=tMZLVhCK/cRZ3XLIv7mRmIoObSBd6xAtDSUNdY9HjUKhBVcId5rE3CU0dVcYnGkixF9Y
	 2yMHlVcfZTc/Hljwq20MbUafSuoWul/ERbcAhILn8WZRQHltrwoqt6771bxFyHnG0K2wE
	 LlZUD+9OhO6OWy6s/PkEoqMIlpmHoS4FCbuzgDEo9p+h8PymtTfmtx9PY1bESfsYzIzI0
	 Ey6LAudBp5fZj4gZRVCjt9HYMchN4+0U47V3+isCPoaPCxT8FipFlacem46kvZVK1H3F1
	 y0BzM60xZVDpI+vtMcIMlPbvhbp3zogP/a+gg0Uk4iqQ5nnd/Az3+m6iXGR7mhmz+qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikRNsQVw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137E4606A683;
	Fri, 18 Dec 2026 05:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikRNsQVw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570143;
	b=nCtqZ6UeMdwxnTAgOfyUtaCguY6oA5T9ZTik6tJEuun2O8F6x1VJnHoTzODBhBn67WSr
	 fuUZME0wa3RGDYzh6QcCLV+WOX++5w9rB2n5GIPe2vsPqMzSroMKzVHIFeC4zsVrJy2Vd
	 0Qaz00zg9SP/3C07mmFvLWU7MxbN4KTzgBdEUcyJoj/XiDn5mmTqkPXBaFWQNRdWulew/
	 1BBMZ6/t+c9rKfJh50U7yTdlnHcbet5z3/1R/Gv9+Ewsbp9QkpK2PBDBY03HkFkTvlMQQ
	 Ody23YGA34NEEOBjutY4So4qgSSBdBTisc8hKsy1p3OM5p/sd6rRL4pa2DqOL71P3HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570143;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l3EUPsP8bS7nSUU+ZJ6XdnPhKAzIorVWdT34titxkkk=;
	b=V7D3qCDMMGwzL/D299iqsmRPe6hzhrDdFbCaRuFlGVoGZlFu8VD8kvazrnZ1mOsLIwwM
	 udxnMrFzqttJgPFJCHOcqfRE5+zUUNODB/In6n5FkA/fpKDDnL3yH85mL8W2RvhzhDKYb
	 /4j+HpkTVcWVJtBy5ond1/kCHsNqQtet0m6MtV4CmJSSH6Gw+2Slt4/Xdv8YCQ+PGqtzs
	 bcpBTJMSumDeSXV+/r5Cg/3rAXuQQyyrqVh8GitlRoaVQDjW3q4FEHWaHqD8pgh8hmvxG
	 kLobBGhXhqAVCmGgrjj9+xLd9ldPFd81ZIN6nTcJBMbEVcmhWT7XDcEzRTQmPkSYDbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D31F61F000DC;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570143;
	bh=l3EUPsP8bS7nSUU+ZJ6XdnPhKAzIorVWdT34titxkkk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ikRNsQVwPpOmw/OOYaXd4n8pTMvQro+XNGUtyYakjyr/shn4rgFujuMRqVNTWL7zm
	 fHLfUGtt49T0W6HpXK8btGOKca199f+I3EX6FBYdKw1k2Jjc1e6QGbL/A9J9oUPPht
	 IDDEoewZM5OjRA84rJhZ4DFD2YxMojzFtaUjShVGqleNx4EE4IaIQyYxOTsbjJTCeY
	 KxTQlsqS8waG0Ap8rBFqOQvT79zgNXpP+5up+LlTLDDjyzwDuA4HCn4IxaPkLaeHdc
	 /tmUWtNDT4c98wt6ZlmOuB0NPsAru6FnUiwnfrbuzWalsJb45dhInRc7aLcfHXLYow
	 A7ZW1rQSrh1WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E90A495E7;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:09 -0500
Subject: [PATCH 3/6] watchdog: mediatek: add MT6835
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
Message-Id: <20261218-b4-mt6835-minimal-v1-3-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=1261;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=WojouCWxpa5etIoIDCmhbGPCM2PWG0AuYGVYtU32BWA=;
 b=uonh/B9dTe2JP6ejmkBzt16KdE8g94jwJMDwBXB1j35rS2r+TKUAScQtD0qm8L6bQZaqwlP1u
 CjwTJ7sGSQ+Bc9AflFRidtU9V2CfZs41jEcqf766blBQQKNv9UH1nAI
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Add the compatible entry for the MediaTek MT6835 TOPRGU watchdog.

MT6835 watchdog registers match MT6589 but the TOPRGU reset layout is
not known from the downstream GPL release, so no match data is provided
and no reset controller is registered.

The driver is needed to stop the Motorola Moto Pad (2026) from
resetting after boot as the bootloader on this device leaves the
watchdog running with a 31 s timeout.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 drivers/watchdog/mtk_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 1630ab65d593..0703368bb1d1 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -595,6 +595,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6589-wdt", .data = &mt6589_data },
 	{ .compatible = "mediatek,mt6735-wdt", .data = &mt6735_data },
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
+	{ .compatible = "mediatek,mt6835-wdt" },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-wdt", .data = &mt7988_data },
 	{ .compatible = "mediatek,mt8167-wdt", .data = &mt8167_data },

-- 
2.56.1


