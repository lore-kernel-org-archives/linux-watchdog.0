Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050684;
	b=F3Fme8j9xW9n1aEadli+wc2OM/UleVXcatHZVsFyn0Y+ntmeOoTYP8aHpyCQK97Lo9vs
	 UWZs4ZbKVGHmhcBhDbAlGvegCg3/3pqkMfHyMLT8ofxcAcjJ8RaqWr8lWis17xxRpIloU
	 /C5zbUBTcWg6JUFUSVH2VE3gHCgjLoeaAlSqloq/B1MWn6/MLNYj7gVzqxkf9C2s8rTwt
	 0+DfkokF5wpYbOB/Irv9NpYRJ20Prw66KOzJpQ4KKpTnfcGMz3hYLyZg5GNLtZ9HHXcZV
	 iZkiLUP4lXE7ruvdrxAa0gXHVTQ1KHwPaBm1cbUB7xe/zytZQ3bliV8l1qAJTUxgGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
	b=aXVoDyuQaxgbDChOVs26QQ+3Fokz1V2HA5we/l0u/Jtmm9YRIXWZe2UamF9DEwJT63KL
	 8YHOOSZGCPxqxdDMsREJn1+ZgASA41N8Y12JWxgOzzsyTgymhb19vQpr6b9QdXg8oknw7
	 Kefe7KnPqECKROj0B9UTM9YJijo0r+klBSp3mtaGk3uGTNlmMrfknBoylQMstbONVpqcl
	 fS7D7kX0ayr0QP8DvgO+lGLffMaLu799vPM9na2V+sPBQvAyny9LcjC4la4nRd/z7c2xw
	 brygbyrp82HiUDVwnbA6NVYNraMhCkCJSCec84trIEwgAduCGBAm3bFuHXzuIzdRp9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/GoyY/b";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AFA606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 04:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80AFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/GoyY/b
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2260756c88.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 20:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050684; x=1797655484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=m/GoyY/bnCQdfvVd+TvN1AdXZVvC+ssTtrygL5lH8ioS0rEipbjiGMYqYZOb5GuDiy
         lpiCNqNDEondTu08y2S82ELdxKOfX580NSprPbO08YH7HGz3HfPQwH1p+8j7C/5acxve
         T9AB2ogRAyYOrSrzeEx97xLPkATk2tqMgPYblshGocZy/MIRr+/jR/0zrRexTakCK9Pu
         Nae0eivssv4YqI3Y4nOXZ6E9169qmyLftNRBozgf1xcjvux54DmLQgUn/8q0kWh6jrNU
         R8wDacVwqM4BFgH4kHxzb1ZnwcMyBJNTphkSFZl6nEblXmeRFjP/2KEbCH6kzK1mVQfT
         W29Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050684; x=1797655484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=1hMLVOD1lVXexiLUTdVGdG3FCNDl3Mqxq0NYu7dsF11gwk76uBCY8RuZSNKJDTTPsx
         bsJTVzX0igPhLEO40ixhuaNYlcvnKX2ZSQCZ6PFiPFDEDlsXB8tPsIPQpWBm3qmJ8902
         0BxKepcwDZ1qByNvzhgrv+tQNbLaT5qn5cjBwAI7Ox5g/Q5lmWcA0y9V+g/qXjNRVXXX
         tI7L2KRdEAPwl7b+3GhgxUIy7LrMSqiC/N/3ZMr5bm52oP2sTQC64mqdw1ynyxztGija
         6Z8eoimNeM8lbf3XGfEw7CTBLo1Jo/3N+Ezugu/qXj547k3FZbH6p+BghdlOBRHi8O4B
         EYqQ==
X-Forwarded-Encrypted: i=1; AL+hErEA+TaFTfBIIfIXCOLI81vEsnnkESEaHbiikLrMqEviV7B6/+HvPzLHO0FKhAZnwUjTR34ugoCc0+x+tS/biQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9TfO3N7UyAXqqK/3g9TwTZwgVKPNQk+rbLKKA8Jb2Ub2r1yvG9
	49Q19RRBc0dkFFIfFKszJKLaynnvOhF8yKiLVgbTBL/s6iGGl2hifrLK
X-Gm-Gg: AZFdTZcQs5aGBC/Mm0siLWDnP5ZbIXTrL5jcd4xSe0fPMDAl4I2SR2X+lxiVMsL2o0x
	vOCwaQTDwMe7STdkgQ1g+jbaibgZsCp/Hn5uJ0j/zX5yK62kFj+gSt9cheuBXl08gTUYtd1t4Op
	rKYWYuTDLKUId+HZOgZMcQzU07IV3y4XuT0bjOSEAil86galjhxbZ9TSkWDC7Cm3BWGew9MY2EM
	tA4R1Cdsr3+o7hUdlXEw95RbYMEo3H9qvZi7wu7/w64VNZhn68NnZAsWCL5FFmENMNtJhtocGNl
	w2CedC5bRTaeBq++YAp4mLbYyxSD76Tw0t749G8rfWhmf14TJgkocMsMV8yYliwkmkoKSGOAOp9
	1Qpujza5mVOhWR72D/to3hyjYJTcwxnzqvfxNXY1/mZ0xQ5mfsT+m5n7C2DZvkiqLEwBdlIxJik
	0YwMw87icU8NzJcNYTQ1VAMMzl0CixRjItiHKWi+N3jj0Tc3ytEStyUuZ6hT3olTri8AbVM94lu
	cK9XEFPkQ089K+nSn4CID06zgHAmryuHiJSS1dSBJngIi+zbfShAlIe4UHoZY584wdM5ar88q8Z
	eml6+n03HSIOGyNTer2A01kKwDAnIs7JZFxqSuXWCXlLrpQUBpWfC/jUzSbhSZ/EErzfO6xQx6o
	ga7PbfQ++Vs3OriWkkP92sQPbX84IYVHSOR20crn1ROa5y7HSzlmi5MIsmf/rhSy/S62yJtXXJJ
	Hh1kI4z6VWN7Qw2ClDS0X7fjR5sCuEJKrAbPjI3/bSkdWnxAQJ/bfaH6aWt/I=
X-Received: by 2002:a05:7022:b153:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b614d973cdmr3400544c88.11.1797050683541;
        Fri, 11 Dec 2026 20:44:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:43 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Fri, 11 Dec 2026 20:44:25 -0800
Message-ID: <20261212044430.1401390-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212044430.1401390-1-rosenp@gmail.com>
References: <20261212044430.1401390-1-rosenp@gmail.com>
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

