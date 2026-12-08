Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709999;
	b=G8g4g0ZQamMblUx7ZshHrE/oPeS4bw4s32siBFxClTM0w4oGpSZ4IRuoJCOe+muU8wmb
	 Kd1oSc9B+XS3ha93YbUiQPuew0pg2cKaKwvp0J0ULSn9vfuDascha7+/1m8qMNLr9/Hp7
	 z/OvutIt3As+7MMz04ltTvX/u2Zv2zArFFPIkGsB7nKqbepdbZ1nNw3dLUh5M3FoWzIm/
	 UrSEIs6HPHr+0E2bSv7CXereoUYym6QcoF8K4l2pE3aa8fLdve5v6Afd3YqQVaim6oaGJ
	 Ig9SDmo7f/zDOvWWXMQRTyuyW5a6lKwDmuNZlGGzFyWcqT3ZAeR7KEGYmZCb0yjooLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b/oQbuCC8OQFb6vjP+fyLupBzrbopofwN3xqXZrV4sQ=;
	b=M8Fszqbekk+3aaoNEbnVj3x2XLyTE1jugd+i44Zi/YsEG3b3AKdzN3pBMVWwZoe9O5Xo
	 g7E15MUK4wYYASe2cKhcRrZ186VJs6ljn6Bvk5xaanzlGHyb7IMEk+JV4S7QRwhw2+xGT
	 h1Gs+gAhbtPJzxrVcdVcX7ZiTS+JU0gHiE2C7Ms3R3w0SXjexeRBEiLIL/OlJNgC9MUdm
	 tpaJtUUPHalgVdoOffP8JkiKpA50/vTE7jG19SPEL5g9lK3qN/WRbNYMDtPhWYZSMWRJI
	 jn5VQcf67jkgqC7pRO6UXnmGQbAuVj/xDBb6EQo6FQbFsKctxHncR8+mmAipNkgNN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Iax+k/lc";
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A1E606A32D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 06:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iax+k/lc
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so3158484eec.1
        for <linux-watchdog@vger.kernel.org>; Mon, 07 Dec 2026 22:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709998; x=1797314798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/oQbuCC8OQFb6vjP+fyLupBzrbopofwN3xqXZrV4sQ=;
        b=Iax+k/lcgf/qpWNy3GEEy+CFimLP5QvTtLUZBEQca6CpP57wClFcTWkN3lfLr17xmq
         m+V/rZODt2rOosE4vUQhUOP6U4IN1otTzcvVdRaRZObDHinZ1rGOvD04iZpmPYNiQXxu
         yLyS05HEpyGSbskoauPVvjzjedq1mOHwlPrJDZ400tBGEul+CLM4/oZqLm1zILgPe4Eg
         S7kV37Jx2HhwCjMjonC7DKcOqfuemtVojEPb9/g6s0bb/c2BJNpwloQTl6dBafhmR7Tt
         CK621DzvtgTDFv42aDcLusOwzyEwBkdJwI6g3ZZAhM0kgkyxn0FxsIPhovTY0rdbwPSA
         Er2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709998; x=1797314798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/oQbuCC8OQFb6vjP+fyLupBzrbopofwN3xqXZrV4sQ=;
        b=KyQtWccAe/Mt/M+lTRb2T+aQdAGabeDlyuqrdqw4nM96jQcHq+BcBpHITaFaSqtsc5
         bh0ldYs32wuU/5rHQBWU2YWbsvVuEPGNhWG/Q0x+VBLU/1UlQ+85oW8Xnfpq0OSVrUic
         EkK7RVkpwzAFYq0Sr8BOyoFbCZWtqTbT1bd54UuILda7ouAw6QAbvf5d3wjD3fTfOsir
         EN8eePYqLO8xfVP69m48QzeMtCKXGfSK0k1z+e1ZKJ62ZdNM5f4UuhbtgVfBplK5j/xn
         A2ncGDNSsVqEC549bXcL7216yw/ewWbNmdxUyvgelY1Qsa6qR2gSgQVG23orlQyQiNRO
         1UEA==
X-Gm-Message-State: AB4q+uH6PfYaLFoNdkecb20bTfmyLJheZrSF7NfiM4EN8b5++A2TgzV2
	20G9PuWFYZn0qld1beNasqVDfLJjUQUjaGTfrJMRnVHbm36uRoEkAjNELrMW2FIZ
X-Gm-Gg: AZFdTZdiOFsHN834YWIu7NSxJgPNj57btqOKrOdEqQKYj6ounbbuZcjuvOTyISzaCBa
	rxmxEX+I9/zuj46nMuf2HdChGvSL0/dZ/D2fng8hBoR3+eNaXTow77ERyXa6cGGXgZivgt3taJz
	Ppi7MUrw97JGm3F16LSJ19i6E4cWdQgzQt8nabjp9Gz6BOYDza2oREwBQw6HEXA4AEv3TkGcb9u
	TPNXlw7h8CmPycwlnkrZGuAkJVzUJO/ahqL2TxFIfIBIxoay+fRokxDRqCHl9Mu9LeZrUW2eWfl
	gdPGHiftY9huORVWCQTyyJiktkw+Z2E/0cJtgcF2TNjfTypw3UtihdeRrFK4hhELle4DpR1xfCG
	ihBa78t7kYm8b2eLEqIXzPpOPl7+BnG8AX6dVnSeiMCdjYTOD3AMvHPrvm17TNUJ7Xegcytn6Kh
	tKQv8T1ZXWuxaZS8BXAmrGzY2dTpgKYlBhLT/twsYMbAAIi40Z4i+/4huAnaX/ndZwcYoa5e4Aq
	R9djUI28YWc1QadNDzmTgYeB7+RWKGi7X4jjs03eyoQpikCCAl9+c5/bLcEF3e9zV6cnUq5oXA7
	rI/EtAEP4IFu/ObYFwAfihFIIK9XAD99oyuJ/r2m8laP8DlBmSLhCOH3hA9OXt5to8Y9460LY+l
	Sem7/u/4oreF4tRPtBpFaqYj7sK4Sf7vrnKLl4I3au6CM0NrkTSI7f55BOJRM+Npo5YCt82DbUL
	qUc2UVUfVpzGp7qXDE5jg=
X-Received: by 2002:a05:693c:69d4:b0:387:48df:e851 with SMTP id 5a478bee46e88-3875218b950mr11867731eec.36.1796709997759;
        Mon, 07 Dec 2026 22:06:37 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm48309938eec.12.2026.12.07.22.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:06:37 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH v2] watchdog: sp805_wdt: remove redundant GPLv2 license header
Date: Mon,  7 Dec 2026 22:06:27 -0800
Message-ID: <20261208060628.92117-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

drivers/watchdog/sp805_wdt.c contains GPLv2 boilerplate text in its
header comment. Remove this text (the file already has an
SPDX-License-Identifier comment). Also take the opportunity to remove
the (outdated) file path from the header, which is bad form.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/watchdog/sp805_wdt.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/watchdog/sp805_wdt.c b/drivers/watchdog/sp805_wdt.c
index 4e4febc52853..c1504b84c3fe 100644
--- a/drivers/watchdog/sp805_wdt.c
+++ b/drivers/watchdog/sp805_wdt.c
@@ -1,15 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
- * drivers/char/watchdog/sp805-wdt.c
- *
  * Watchdog driver for ARM SP805 watchdog module
  *
  * Copyright (C) 2010 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2 or later. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/device.h>
-- 
2.43.0

