Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319090;
	b=XSvb2j7XCrkqCQLhSRKxsqGJxXpeTnAKkyS8kigjjyi1xhmMzgyFPYSjYoY6xTkkY1ID
	 cwVdeT31aDd5e9MN0B3fLKWaihGkVBjSCnYrFau4MyQracMVSBsL9P4ss1KbLiGQBS0a7
	 hEJi1MCmWAymDmptIFXNAhFhUV9kjFdHxKNf+oq2T6qvLXUpFumV3H9IJoejePJFTwBjM
	 xFcco+zeW/7+9JAGBq8+a92ETd0ueUcKzCwqInh2bENnyvTAxQL5MFbMArNFme10EPgCf
	 RoMDgBHJyxm+/e881pQ0ZNCfbOjV8qf/YISeZ6x6Y+xD8N9jaSJfznJPGcJUNvT0+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7PWPBhXiDH1WyTMdYG5aIYo9zVIXVcgAu4gp3r2wWLA=;
	b=TWdDWFCcen+0x06Dl1MIv6K6tfBPvraL8bQky4ptRxWrV9DNd6qh/eKEIwGTvwiTvFY2
	 41Rn7W5xqFdNmpCOuIJId8T5a/4jjPQNeKn2POjalKWqQrJyHFYUd+nAlzDCN7e+e9MdK
	 7BP/iyVSlWpGZiEBd+bbK6HC5G0d98oKCexbY7mFnzjVBkomn41gQ0wVLidUeaFJ+v0Yd
	 A6XBDzpJEin7fKfXQKzN27HMrSQLyn+whtom+HfAEUrRJDg/b9mXQn3fcNVHhdWJfDaFP
	 tJik66VUIrJax7l1C0w2VZIht37SZinFj0XxPDpBJ5T9ZPrWv3JDdAZkKLO6Ad20z7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJMPnn0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172F1606A685;
	Thu,  3 Dec 2026 17:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJMPnn0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF0D1F00898;
	Thu,  3 Dec 2026 17:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319089;
	bh=7PWPBhXiDH1WyTMdYG5aIYo9zVIXVcgAu4gp3r2wWLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kJMPnn0h328nmagS4cGtNIaXBu+Km0YmAQ29tq23vN9wetEoMdejLTRG5sXcLjTNg
	 Hg/unqjz4vu71GUTDPwy54SMQU7UHAnlvreJROrv5OjKs/WtUsOp+/Ea8A3ZuwB0t5
	 Cr9xIf0/96HxUKtEaJw3ZYQNkFccb2EDMxjtFudgHoeNc32j0FImrJMdC7LfYpliR8
	 S3v51vrITUh+PhAIngG6XrTAH8PjGgvCvcFykQi4aAD1uUuDdSoUMKn+PaRH4aVt6K
	 S0+kyZBu//07yah0f057uErwMJ9l/e2qiNCjrUFvu/rzC5Iq4IM9PAFZp6sHXCD3rd
	 dh7zOM4WF2lCg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation
Date: Thu,  3 Dec 2026 17:30:09 +0000
Message-ID: <20261203173039.1142495-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203173039.1142495-1-lee@kernel.org>
References: <20261203173039.1142495-1-lee@kernel.org>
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

For RZ/T2H SoCs, MILLI * timeout_cycles * cks_div equals 33,554,432,000,
which overflows 32-bit unsigned long on 32-bit builds.

Perform the multiplication in 64-bit arithmetic and divide using
div64_ul().

Fixes: 2b2069763527 ("watchdog: rzv2h: Add support for RZ/T2H")
Closes: https://sashiko.dev/#/bug/linux-441577c6-bf0c-46ed-bc43-676afdcc85bf
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/watchdog/rzv2h_wdt.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/rzv2h_wdt.c b/drivers/watchdog/rzv2h_wdt.c
index 67869468edd8..81bf6a36b139 100644
--- a/drivers/watchdog/rzv2h_wdt.c
+++ b/drivers/watchdog/rzv2h_wdt.c
@@ -8,6 +8,7 @@
 #include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -310,8 +311,9 @@ static int rzv2h_wdt_probe(struct platform_device *pdev)
 	if (!rate)
 		return dev_err_probe(dev, -EINVAL, "Invalid clock rate\n");
 
-	priv->wdev.max_hw_heartbeat_ms = (MILLI * priv->of_data->timeout_cycles *
-					  priv->of_data->cks_div) / rate;
+	priv->wdev.max_hw_heartbeat_ms =
+		div64_ul((u64)MILLI * priv->of_data->timeout_cycles *
+			 priv->of_data->cks_div, rate);
 	dev_dbg(dev, "max hw timeout of %dms\n", priv->wdev.max_hw_heartbeat_ms);
 
 	ret = devm_pm_runtime_enable(dev);
-- 
2.56.1.911.g883d8bcb20-goog

