Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118650;
	b=UCSBNfgJ1Agh+DPs3zrdUaxPCYYd9xYHnfe2yqxQkRBL+1QInK6quxkeslb851oq7mKe
	 6msXpt1T/eT7aengXZgfgnvgrbtLwL4nR4RId2cBnN3Jl7mCe8Kx7Db/D28z3aMTVbqKh
	 TqA9L78JSEjYSgMcLcigFTQuhadG5++um9+Hl6S0rh543O057pw+9h934umqPbVfCG/06
	 eLSc82CvJg8TaAl0r7puiVj9N0ZdV04EOEQWHqFKdMGUxu05LsQzi/G9Hk0TF9FUm45UJ
	 Vv4Hj1q4r1ghzPBiF0zfhXkT02zdiQA3SaCUKgsVpfZKj/MpU7qD+rSSHr7ZX6Pr7Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F0OP5y9j7z99zlPnagJqqU0esvV1AiPykNC5zXQ5bwE=;
	b=FHsyCUP8cf8Lz4ig3Qz7hIgifQdAWUKR6XpnmQkQmXq42rK41eYh1cRCFhd/RAbgq1ef
	 CzhLVBA6wX01CYgW+knoo2z0W96ZH+6N/CiZFf2tCW78MByOZTZ2gk4eyKaEE25vbqrg3
	 PLwlW8YZAy199f+6rtTpAehyTOGOGTdsb8GlqzOiLJHOKPpIySO8yrOkCS6z63HqtUD9U
	 utgWG3HcFHiNBGuEPD8T/sVC7NyuRUxsoKTj2Mi1g3bfZ52lmansUHjP1xeT0xRE/nVH/
	 zfhrt1OS5K46/RxydajkPGbw7KtnWNOggxOiP3QCUb1eSk0XQyvKSt9rr6JGMdFagJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSzYLyBy;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35EC606A339
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35EC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSzYLyBy
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5373480eec.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 15:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118649; x=1797723449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F0OP5y9j7z99zlPnagJqqU0esvV1AiPykNC5zXQ5bwE=;
        b=vSzYLyByPHxAC07mVEPApIlc+48sijnP8oRaJ+8k+ZO8lG688in/82lJDO/3OKHgCX
         xVn0HyfZPLv5H8qgJlDDh9xi0y3UGFzc4VdlT2+LcWAEMlwntI2QrbtQvEgtH6N/TFzL
         7fUEbZUaYzmyGYUixqKovIkSiuoXkckrsqO6NMYsSUra19AsiQUwbssoNATRXmAetME8
         zJNtnO7VcNv4QirxsF2I4SQyvFmaHke5zo919rjP1vAbFv7ec5o8TQ2oK0uvmF5vF27G
         Ce/btGPpuulrQhhedPcwVn4ET0JJZmW6DQB5z6bzRXuTNv81gJEWd8fZc5oc2Hff9zRr
         I6NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118649; x=1797723449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F0OP5y9j7z99zlPnagJqqU0esvV1AiPykNC5zXQ5bwE=;
        b=EO8bEBGuyVEnG/2G1imQ1szpgvlXZIa1xHDEkVoVxXuPE92z+D/3V9Iu6S7ucaz7dr
         b0/H/D+LLCQz64rUze56twJex2GtATU8Ni+l3xM5Mp1+iG3Z1Ax9VSGrtxi49mQ1efxp
         Fw9AdS5vxwZjAFtNf2NAgZryQ4sB2QdWXGZ3jrPgml4MJ1HB158bPor0W3JzEpcileVl
         iVbjrUBNtk2czpr2HIcVQoaj/YXf4XGLKaNF50yQAOMlgKtGSyNuNGohlvMM2CFBK0/x
         tclhuRd+/h10FyimcH7mtpepcrbmXfSUEz/s8hmwDkFAQ4WfkJ7ks0faxO4CksOPttGr
         2NMg==
X-Gm-Message-State: AB4q+uF3J7GfOGbMrANIG4qTPK9rXgsi8PqitFE5IOTy3IYSt+d403TP
	vA2OTZulUorW5WQI8O896mLgSItii9nxR5NAUqH/PMMzdi2i8Er/SxTq
X-Gm-Gg: AZFdTZew+5sHM/lKgVwGQ9qdaCxOiJVX4V1QvEUlW4uKcfnBixYhDar2q5h6ZpTm98G
	eP1+D5GG5KiI5e3LMdg0BZjypNIZU06Og5PpxKc0uS/63nHGF49bHGKPpn1HKxOA5Tr9Ac8i6LS
	4zXpiv8r+BcZad2gs+b+eAf1TKwE6fmz8buoKbnfp42kDKG7bLHjD+qBc+gbYPYcCjkl0jurZXf
	s8VPhrQOcKpqVK5QtSTYgOzDN+R1S69SFJ7KGNrkAkPt3QRQFVnIAlKSyHAPGuthMKuk8vduUXu
	iA4z+vr6bu7JhSHO33Wqws3XXstb/YXltNNiMR0kwrWOLDu3+nSLYrG8hVl/pOx9Dc4OfrNM6+t
	U2XtU8tMdIB1JyhvNG41Dt2X4ZGof9CdmYHFLNYkq51NYgi+x0997nExD9MiL6Dze5JO2dMuKuc
	Z1wwE077hom9Kz0JlWZB/72WCgWvXNPcvkHvnNaVYiW9HXqxI4US61EIRKNTG3MWqg9S3vBZS8W
	ppSZqWGUSXsdgDvMY8aBauIJuqIQ2PmsSeKfyMkwxKsKmY1gkjfbA13IQmSPThTepNPf6jjM8VI
	MOmoT8JEZcNgy4L9wQZo7YNNEifW1TB9O10GMkVf+QjLS0kpy+m4p+HAT1TnZx9FG+yDIxsKMGO
	0Hrs806FJdRDYXIqkSetMhAbI1/XOcp9ELo5f1hkcaEDtOfLb2BYgTYlksK0XiL9ccvNoTP98WS
	bcGUZSHrrbBppcXmhoBWKWvqHu6IdRjLjttcVLy+C1JmmG1sRKOfcjRa/Ft3I=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr2294346eec.13.1797118648942;
        Sat, 12 Dec 2026 15:37:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:28 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v6 6/6] watchdog: booke_wdt: drop stale header line, load message and alias
Date: Sat, 12 Dec 2026 15:37:10 -0800
Message-ID: <20261212233710.415874-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212233710.415874-1-rosenp@gmail.com>
References: <20261212233710.415874-1-rosenp@gmail.com>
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

The maintainer named at the top of the file has not maintained the
driver for years, the "driver loaded" message says nothing the driver
being registered does not, and the MODULE_ALIAS() only repeats the
module name.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1d63d8c66a51..9f1f4356a08a 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -3,7 +3,6 @@
  * Watchdog timer for PowerPC Book-E systems
  *
  * Author: Matthew McClintock
- * Maintainer: Kumar Gala <galak@kernel.crashing.org>
  *
  * Copyright 2005, 2008, 2010-2011 Freescale Semiconductor Inc.
  */
@@ -327,7 +326,6 @@ static int __init booke_wdt_init(void)
 	bool running = false;
 	int ret = 0;
 
-	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
 
 	/*
@@ -378,6 +376,5 @@ static int __init booke_wdt_init(void)
 module_init(booke_wdt_init);
 module_exit(booke_wdt_exit);
 
-MODULE_ALIAS("booke_wdt");
 MODULE_DESCRIPTION("PowerPC Book-E watchdog driver");
 MODULE_LICENSE("GPL");
-- 
2.56.1

