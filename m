Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241078;
	b=moom7sahIth9Kqrad0TWRsH07iFKjsVPJsE2EwFd7iVUHI9VKxlxhF+KX+J92JWPMKn/
	 GIDI2HbZ4oslYBd+ux68Jg1mtdtTnqbI4+74FoLpLm0FDawVDOyPRqg41+/wwVmuBGp0h
	 QkAzH/Z7o5n1OecxjteJMiH0YWsZQUPCG49PTkoVT6vJ/Ig82AI9IJyeZPYPZ7yNPCSlf
	 85FynEbw4DdsuWVy/anxFeXIBFzE06rPwHerTJdGKZ/g8ZXYJYonSOB92dlG5prBh2oq0
	 ZG3J70arfuGrCqqM21yx1O1emJq+QNbX2zCAao8o2t3T7XvvSZVHFvG1BToYqumZaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BWP9uQn5kWlvckI4ueacHJ3vlJW/4nTdw6czSxepwU8=;
	b=cNrPw3mUxDhgDYyJUdURtJ6FcvW7WhRYOHgigMY+Pe99oRqkL6Eug0DQzYKbbz0owsp7
	 B8gCBiRqsgRuk0NcWsWIVTOnox/2VzBxTNDMBGzWB+g0B76ZmcK3EHpXtn0UHgHd/4pos
	 Gi1E5X3qDk5UKPoA0XwO4hvALgmhOKF7GtzTGDEvOTqqFYL2jDUnJcS2pYyDzj9C8fIMs
	 S97gUe1dsAwvLK3W2bi7hCx5VhHFU0FNKLp5iQfIZE3V9TseUsMcx2/l/ZAO78WKjwqMh
	 eFHLlS+NRdAiELdMTsZbT6Gnz4Kd2NVMHJv6Yxe4wiatmw5VcXBL/IyykgGLeZqn1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW+OboZu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE5606A32D;
	Mon, 14 Dec 2026 09:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW+OboZu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494FA1F01563;
	Mon, 14 Dec 2026 09:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241077;
	bh=BWP9uQn5kWlvckI4ueacHJ3vlJW/4nTdw6czSxepwU8=;
	h=From:To:Cc:Subject:Date;
	b=IW+OboZu6Eh+3VvCPdD2ByqFAU0YeyFOKPRERMfcskc+WNgwqjdPzHLNfgmlqgrc/
	 J5UWizuetNz74YoD+jjJqjaP8yB/lmQHTX0psCCgC++LeUtTj89ieONBOLfQc/WLfw
	 nSOjRFUFCOvy7jffbrxvm2uqKZv18qsZ+3h29JmMlF1LOclf7qR2mKHCArVMgoz4fe
	 FFG+gIpgNs3njG4kx/4cAtxlPy/RN3+fQ5YGoe0+FmtIrLMToxXyH75TsTma3YVMJI
	 dvFW3gEDRnArnc3x4Lpzhwd/MbDxjJLyqWGxU/Aalf+IxqS44PYnGkmErhJKEfdcdq
	 SHpBws6Rj1DBQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Cc: linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] watchdog: octeon-wdt: fix the period on CN30XX
Date: Mon, 14 Dec 2026 10:37:53 +0100
Message-ID: <20261214093753.18153-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The CN30XX watchdog counter decrements every 128 clocks rather than
256, so each period was half the computed length and the watchdog
reset the chip at half the configured timeout.

Fixes: 4c076fb41ac9 ("WATCHDOG: Add watchdog driver for OCTEON SOCs")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/watchdog/octeon-wdt-main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
index d29a63899847..930c4a218093 100644
--- a/drivers/watchdog/octeon-wdt-main.c
+++ b/drivers/watchdog/octeon-wdt-main.c
@@ -538,6 +538,8 @@ static int __init octeon_wdt_init(void)
 		divisor = 0x200;
 	else if (OCTEON_IS_MODEL(OCTEON_CN78XX))
 		divisor = 0x400;
+	else if (OCTEON_IS_MODEL(OCTEON_CN30XX))
+		divisor = 0x80;
 	else
 		divisor = 0x100;
 

base-commit: 132681e73aefe274eb369854f6d142f125be5a32
-- 
2.47.3

