Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046435;
	b=MXxeQFLLEiZUQf9In0UaPTAqT8ezPFAoBwdPnSGrUmPeqaW8EcmbehKu36kfUzdC2Lmf
	 9zZ6x1UqkPmj4rBkh9B1vB3yvwmx0kuhh8J1MbzDFvZyosVRYw0iRpECtYchtE02lDJ00
	 /PFLP/rhHCCHl93nV88nHOcuMMY/zqRKURV7ejMgYyb5j/eanJGDW0hu94s8YRv81yDT8
	 0RUIzG3aBRM50QEvJNXaslV0DCD8A29aYMPEYe9escLjVIcb5eBWcJXI1C5QbQqmXl3bj
	 UJl12buhzGYHEiaOghaKS1KetMv/aSRR4cYM3+rUgbdXQfcCQVOcPcLpWKaHy+k6uqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
	b=FaAEpYE1FNnxbFfJtwIpaaDQjUEPTAhBCr1eafb3wuhoIvDmdULN0emb1G7ln724fv7/
	 4CdrubM4pBwzEYYymUNPKZ1XPQqci7lA6uu4VuwjPYKcKvhRR3WVN0nxavhcD6gQPzgPP
	 um4E3RATGHCjj3GgwIKhr1WsIhWFQc/6aNfyosk18VsCFEgQDzun0Qq57LuGefHcl2M7x
	 YeaPYQN7dVKxxR1gQ769AN4sEZ9WHUTXaLZaldJ7j9vhQpy0jATM2V3GiIk1Qf5w5NWo4
	 pYP8F7KAHOvGseUfjVOPpnxC8yQHxsjhP3ohc/93wGXuZL9+rn/wc4nKaZRpgk9Pz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9iwi3d3;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F0D606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9iwi3d3
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so975743a91.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046434; x=1797651234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=T9iwi3d3TmbzID9hV+dDm+7SamHgOMMjyM1ZhBFZC8hc4ImwfpC2NVhDB/Ls+m9vO9
         cpMXaTFAszjZQhPReJirWLTdirVGtZ7gpMfNKt4knFP+EyMghnwlIpaGXKbMITiKb2ZN
         /TK4uXCbPIBvxqz2XRjAfWZwXQmd8w/81Kq7NO5IHJUYoAWkmYc1dJ+hCchCA1HDNnWw
         QXELCuP4tQCr5dp+e9W/hn0xB+OeGyLk5/W85PFBgZCDHY5rkpjaf3BWRErMFqFmQi9e
         mlfsbGdmvUP0SbvYsU3H7StttkMJe3mCN5Dy70gck3v45Ih1FX9xwjH9Ql7qVLg/V2eZ
         jIXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046434; x=1797651234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=jRTFTVLYv5IYMxm4ie/BnPX0rT60dgzrmlJ9JMT1g2tmH32Es5IgiwuaWS58jEsQie
         CoOHjpigCLBL3gNCQtvk9TGXUUvRlfjO9iKtMj8Vks9hH9JQpJ7Ygm9o4c2pikdz52T0
         ijx41cNDC17bQLyYyzslEdTsKHS/Z0HfOupjsDv8dG95+KoN7uw99HydB4r0FRpd86YJ
         JVEet3Ama58XFfUrXyiQH3NqPSjdfmjbXm3eRu/Ufre/owyy8ojt3FGQi/f5NfKQIyqZ
         fHKoTuqe18UZW6XS3TYZrlZqCrzJW9kPjHDZ9sGL2QZyPO37ui7R1yabn27i92UY783M
         t6mw==
X-Forwarded-Encrypted: i=1; AL+hErGUl2L6t3Q4PR4BdPvn9BlAXMYf0QznGeVLzVqGJzF+v2+pE2X4Pii/Muj0Cb7gDKQtUb0Kaq59W6u+TwI85g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRhwUp0NFyCHfFrLqovnZUVpTPs9FV7tHoyU0X3KR0lgPiG/B2
	TOt2KrjvwfY7W9icDnxG8lDf3nPm5u1hNb4QA7bsY2B9f58hOJr1vdM9
X-Gm-Gg: AZFdTZcq+F8cQHX53RTB1OaPx6PYideU9ECqAhU4HLF4riX1N8NgfQ+mmKb0owF4qYL
	1JkQXwABxA6EcnChINdeAgdrzT+Qr5nop2aNCZheQojvJrxnRhUWgYiVmz++/lL10rnbw1CHhy1
	lXt3a0XQeMBKEvn0w9V26Bo6OiL4xZIC4zoIEtXeIiJyxHlyuDsrzNE8xglWGI/W5vbNRDAsxso
	AZ4oSxTK5OPyBjKmKL67i0HMmy2lZDaHhtVWjBoCtC/2YFXzI6JIADmB9TU5em2KYdUxsB8iL9R
	ltC81wqAmnHLju3PoEsyg2GlL8JBrFO3VpQAmr5HrHZFGpfsuf4Dl6C8m8MTal+LvSSjxX9q9jG
	J6Ity5bYOh6OYGcVzopDQglP3l451r9AUs0cfA/LTfcdcMSlHu84VZXlGxnf4w4fRC+c/W+Rirf
	2cEznDtNHMke2p8ExqQugt15L/TSkFqnv1SMEyIrhFAZZ/i5Nbo239StWJKM/sFwvEw69oosbrI
	sE2A/BYC1kaWW6XizS3SaaZRrJD5l/acRS/ep8FR77JEk+1J+V8gHeHlkD/gBRd+3TgCed6XkBn
	UaFaiRKk6cdlD/WlQqG1b/OqGRpMxHKcQ2bkqxdwW6xxnqZUgdRsDikcRvn2wHCxklwWQP2jknX
	gcH+j1CtPfDsz/ibioopQQrGgFaCirS2bgAvKBLdFG9jFLLXfdy2VpVr+RIsmbSK0wmAo8KCBs4
	s5NK6nl4R6fAKsoPeK3bihS51wZq31ttfkx0g9NqIRmd+h2tPLFMhH86ITzD4=
X-Received: by 2002:a17:90b:2d07:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b8e0625ed5mr502504a91.18.1797046434204;
        Fri, 11 Dec 2026 19:33:54 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:33:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Fri, 11 Dec 2026 19:33:41 -0800
Message-ID: <20261212033346.1029423-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212033346.1029423-1-rosenp@gmail.com>
References: <20261212033346.1029423-1-rosenp@gmail.com>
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

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The 4xx watchdog cannot be stopped once it is started. Leave it running
and set WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it
before that, as the core's first ping comes half a heartbeat after the
stop, however long ago the last ping was.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..e47427f35f67 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -154,8 +154,9 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * TCR[WRC] cannot be changed once it has been set to non-zero, but on e500
+ * we can effectively disable the watchdog by setting its period to the
+ * maximum value, which is period 0.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +181,19 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * On 4xx, period 0 is the shortest period (2^21 time base clocks), so
+	 * the disable sequence resets the board within milliseconds. The
+	 * watchdog cannot be stopped there once TCR[WRC] is set: keep it
+	 * running and let the watchdog core ping it. Ping it now, as the
+	 * core's first ping only comes half a heartbeat later.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_E500)) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 
-- 
2.56.1

