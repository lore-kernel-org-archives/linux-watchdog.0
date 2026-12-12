Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118649;
	b=0uJJenWQ/HinM7Sm62sztxgqT117sV0Uw0jkSTJu96UoWteraESSk/Cn6he522zitQBH
	 zUpJWReTm7dXRWl/1a01GZBo0PCUexGcwpGqpf/Tzu2+A2JHZpudaXJjWz9vlkSa0OUQG
	 MyfFLAyVIfoS0Ozj1ynFfPeq9jNAObzq1TBJcLokpFbh+RHAKYbiPJyM4gK0m/22pamMV
	 npcR1So+0hSWhKX0lDujad1hB035qS4Ffjb6XPxRmuRDdtTMV61JTzkxnd27yW4FuAZ+g
	 fnkxJQfqYwRiyvxhygrxKrjFc9PoKfkLRIBncTMrAbHikftNPZ563U9R1KGIR5j2YBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y+3akBE0mFQOcMlbfL6sStTQ2iseM1oNQPuhByv1q8g=;
	b=LxmOnQdABosq6H3Lpbskpxiu4a9HaflVSCmVr9NvaVkajzN+sJXwTc/bJtPfU7TcnwUj
	 b+R84v77Sq4nQaJFGoS78hxpJ4jBErpJrWD0QOzXYs23gxjVYby+NdkhRyCC6/j5R3nnJ
	 yH7Gi1Wn0gW1S8sekdJGoSXBNhb5i0OMC7CKtIh0Qdb+74LG5ovv3v6ptgTU2ypAdmPZX
	 vxe4Yd8M3zFPybpXolaJvFDtEoDWWz7pB5GiUen+/mncwJxWwzpC13y3LDF1DIsPvy+RT
	 eG6iGscisAW9eJ+ga9BQfqVmsDnF37uKvMBWOwqlsIyXQ7S7Q/saMAnogqooykyVIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qD0psEYR;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22EE606A327
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qD0psEYR
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5373463eec.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 15:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118648; x=1797723448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+3akBE0mFQOcMlbfL6sStTQ2iseM1oNQPuhByv1q8g=;
        b=qD0psEYRfSndDf9LlIYaWfAObl+fPKvXG+ThbDHRcvE5UWuG8kcgXgdE57io3d69Wx
         YhrJYSAC0Ax5i4s2DAAXjKhKKC7k6aE/l523tmbWgdItvY8M+SEZ2r1rryPbDYT8C2pb
         ZoxwHsaQreehN3cCkcUH5mCmjiIzYThtnDOUYvcSlmlYvir63awvGd1PRqBuu8Y/MqTy
         V0qhMAHaT08NfM3gU0LWEapwj+XdHh3jTktZRMWrnxJ7e4q/ozENbmugqvOJ2GB6SAuP
         ox1OnSo9PFsNw6jma0lMa8QSMx+Z3xTo3XhI5hiJigpyQkiPaKbcl/FMD3FS8EQ9Euq4
         hLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118648; x=1797723448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+3akBE0mFQOcMlbfL6sStTQ2iseM1oNQPuhByv1q8g=;
        b=JzN5/xJfHUkY6neGSRp4Rh8SiWy9xpgBVQ3GgJ+NWFFHmYEIgSXqaeAw6kw/pZjftL
         J9ym4ReaeUt9QLLspr2V4ksDR1adSbt8nBfB20lepssI7dwJIOoe04Tu8n35xKLmM2GQ
         pXLqGLkBkrX5FF8FWNQK1bJSdQzJjgUCwgM5WAxqy8Qy815IjGEtPwMR35YJu05Py2CC
         zAiF1PnMZdweYPL/pUJme3Haexk48cXIG71lZmlN1Dl1omaSCaRajG9csLacvxhYOxXE
         2fiqOFBVMdrGY/y2fJZKfhz9eV54xGi46YBgF8zrH/BPGq7xFKvK5j5ozo2z8aFd1NGK
         RqSg==
X-Gm-Message-State: AB4q+uGIGu7U3NhpN/MRDjVMDPbezMRmYCKd03W5dNCyeEfO+BP83ZDK
	zV48uwxSGmbxJ4qAnN4EYrM9omhwVaiD9p/BERSu/fFgKv9SyrrD78ev
X-Gm-Gg: AZFdTZcOvsRHfPFgZF0lidEWdK18t45NATcLlMbAP0yM07L+WEfaobCLq7/2zwkDune
	mOsFHrie4MlQ6YZbId2e23/mU1bRjP+cBWJ57fUC5hZgiHMEyKcVnwaVuWAzchhQ6q19CXkh5uI
	p9rH1BY8/Uc85MLW6QESvKiXLpQnAPbC8scqjw0hl+6pm1B1UH/9YwQferuvZSKL/80lF/4NVrG
	dXOlTledkuFie2VyrnhL3S4q+XwgZQTndzPfF2XojzDx4yAUeNI8kidYo7BKP7XNZ4wLJeIbm/k
	RSAV5Bc62Cb5AQZtdk7YqUivVCiPWMe+13xcSHLwIt3wEvHPdASPJgdWaEhRnpOwjAS8KgD35ZW
	hR3ao7jz9tklhnZOatyFQMZ0Ti99gPydkhBVg6jMwPT8iua6AHIvCZfIkM1zBYvFIE9kzqBjy7B
	0G1dszc3LaIp6FRhDbR3WyzSzISRsRd1fKz7EjnUyu19IjKk1+PXeEpHokMBR4jTaEVgXLO8blG
	kcysMi+WdQDajBu3lMDGAGuaQUiae7I1MmxniL/e4hn8hpc+GesFKKepyqB5js00iRW43/rlc14
	b53z6WKc148B4yd5fLgjRR7RMZTCy4NHgRTSM/EX3moIx0swfH2GM9mXzVDRmUMgKyKvuPX/od4
	7ZTfxbkZYwRtWX9SIzYYHSZ3oQ5aNjm1ZvYFJux34bt1NuhNL1IaGvANHHFz6sVAYC6mWiR8ZkW
	ku/0FGHcPhG/daCWNbXZu4VCJJLw/mjs+zM7UklhhCne7IAwOyFH7ZUrwmatQ=
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr2207644eec.25.1797118647935;
        Sat, 12 Dec 2026 15:37:27 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:27 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v6 5/6] watchdog: booke_wdt: tell the watchdog core about a running watchdog
Date: Sat, 12 Dec 2026 15:37:09 -0800
Message-ID: <20261212233710.415874-6-rosenp@gmail.com>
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

With booke_wdt_enabled=1 the driver starts the watchdog at boot, and a
bootloader or a previous kernel (kexec) can leave it running, but the
driver does not set WDOG_HW_RUNNING. The watchdog core then does not
ping it until userspace opens the device, and the board resets if that
takes longer than the timeout.

TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the
watchdog was started. On e500 the stop sequence leaves it set with
period 0, and early boot clears TCR[WPEXT], leaving periods 1 to 3. They
all practically never expire, and the driver never sets them, so on
e500 the watchdog only counts as running with a nonzero TCR[WPEXT]. TCR
is per CPU, and a bootloader may only start the watchdog on one of them,
so check all CPUs.

If the watchdog runs, start it again, so that every CPU gets the period,
TCR[WIE] and a reset type, and set WDOG_HW_RUNNING, so the core pings it
until it is opened. Opening the device then only pings it. Do not
change a reset type that is already set, and give the CPUs without one
the reset type found on another CPU, so that all CPUs reset the same
way. Only write the period in set_timeout() while the watchdog runs, as
on e500 that would start a stopped watchdog again, for example when the
driver is reloaded.

If the device then fails to register, stop the watchdog again where it
can be stopped, as nothing would ping it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 61 ++++++++++++++++++++++++++++++++++--
 1 file changed, 58 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 4a63c54d36b9..1d63d8c66a51 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -60,6 +60,9 @@ MODULE_PARM_DESC(nowayout,
 		"Watchdog cannot be stopped once started (default="
 				__stringify(WATCHDOG_NOWAYOUT) ")");
 
+/* Reset type for CPUs that have none set yet */
+static u32 booke_wdt_wrc = TCR_WRC(WRC_CHIP);
+
 /*
  * A watchdog event is a 0 to 1 transition of the time base bit selected by
  * the period. The first event after a ping comes up to one period later and
@@ -174,7 +177,13 @@ static void __booke_wdt_enable(void *data)
 	__booke_wdt_ping(NULL);
 	val = mfspr(SPRN_TCR);
 	val &= ~WDTP_MASK;
-	val |= (TCR_WIE|TCR_WRC(WRC_CHIP)|WDTP(sec_to_period(wdog->timeout)));
+	val |= TCR_WIE | WDTP(sec_to_period(wdog->timeout));
+	/*
+	 * Keep the reset type set by the bootloader or a previous kernel,
+	 * and use it on the CPUs where none is set yet.
+	 */
+	if (!(val & TCR_WRC_MASK))
+		val |= booke_wdt_wrc;
 
 	mtspr(SPRN_TCR, val);
 }
@@ -237,7 +246,12 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 		timeout = period_to_sec(sec_to_period(timeout));
 
 	wdt_dev->timeout = timeout;
-	booke_wdt_set(wdt_dev);
+	/*
+	 * On e500 a stopped watchdog keeps TCR[WRC] set, so writing the
+	 * period would start it again. booke_wdt_start() sets the period.
+	 */
+	if (watchdog_active(wdt_dev) || watchdog_hw_running(wdt_dev))
+		booke_wdt_set(wdt_dev);
 
 	return 0;
 }
@@ -276,6 +290,33 @@ static void __booke_wdt_clear_reset(void *data)
 	}
 }
 
+/*
+ * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watchdog
+ * was started, by the bootloader, a previous kernel or this driver before it
+ * was reloaded. Where WDT_CAN_STOP, a stopped watchdog has period 0, which
+ * practically never expires.
+ *
+ * Early boot on e500 clears TCR[WPEXT] (32-bit) or all of TCR (64-bit), so
+ * a watchdog started before the kernel is left with a period of 3 or less,
+ * at least 2^61 time base clocks, and no longer resets the board. Periods 1
+ * to 3 practically never expire either, and the driver never sets them, so
+ * on e500 the watchdog only counts as running with a nonzero TCR[WPEXT].
+ *
+ * Also note the reset type, so that CPUs without one get the same.
+ */
+static void __booke_wdt_check_running(void *data)
+{
+	bool *running = data;
+	u32 val = mfspr(SPRN_TCR);
+
+	if (!(val & TCR_WRC_MASK))
+		return;
+
+	WRITE_ONCE(booke_wdt_wrc, val & TCR_WRC_MASK);
+	if (!WDT_CAN_STOP || (val & WDTP(0x3c)))
+		WRITE_ONCE(*running, true);
+}
+
 static void __exit booke_wdt_exit(void)
 {
 	watchdog_unregister_device(&booke_wdt_dev);
@@ -283,6 +324,7 @@ static void __exit booke_wdt_exit(void)
 
 static int __init booke_wdt_init(void)
 {
+	bool running = false;
 	int ret = 0;
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
@@ -301,6 +343,9 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
+	/* TCR is per CPU, and a bootloader may only start it on one of them */
+	on_each_cpu(__booke_wdt_check_running, &running, 1);
+
 	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
 	booke_wdt_dev.timeout = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
 	if (booke_wdt_period >= MIN_WDT_PERIOD &&
@@ -312,10 +357,20 @@ static int __init booke_wdt_init(void)
 	watchdog_init_timeout(&booke_wdt_dev, timeout, NULL);
 	booke_wdt_set_timeout(&booke_wdt_dev, booke_wdt_dev.timeout);
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	if (booke_wdt_enabled)
+
+	/*
+	 * Start a running watchdog again, to set it up the same way on all
+	 * CPUs, and let the watchdog core ping it until it is opened.
+	 */
+	if (booke_wdt_enabled || running) {
 		booke_wdt_start(&booke_wdt_dev);
+		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);
+	}
 
 	ret = watchdog_register_device(&booke_wdt_dev);
+	if (ret && test_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status) &&
+	    WDT_CAN_STOP)
+		booke_wdt_stop(&booke_wdt_dev);
 
 	return ret;
 }
-- 
2.56.1

