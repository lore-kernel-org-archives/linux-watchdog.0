Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262551;
	b=Cx/g0472tavkEwPDvhVZvqO7k58QNrf/VOZJx6XZIxNLanePodPy70IsUxHdMyzFEe6Q
	 hfKePl37yMzxdQGvfo+l27Bz+XtwhbluF97BOavDvCYgitgAqR0WE+O0Ksw0vSGMJH4Vg
	 amwAwG/F0yN7oKSPUy8s6sg9EihGmCef0G2BzDdYz8e3YMpTc4nyTNqi7xRAogZLXBA5i
	 2mkeIKEWumtO2oSgQM+/Q4+2VT0gaPPWNRVNLs7OffzPRkCy8Y7w7gHJx39KwrtY533Qq
	 7j1rrQpRzTgUinfe44IeLgzLDCPJgjaqj/X/ysFiG4pM8T1A67d8tPbvFpQku+/BdWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j19DrW2ltUFJAADjP8J6+4qcXNory84m833jukvjMC0=;
	b=X/85XmNHQzX4Vn4GMAsubGp0dAUkoYPWClcvuuYdC2J0ruLra3rMBC7o9Bf4lnJqMYs1
	 DppeLtzGsgEfEWmnYwcZCy6XESzL7WiT3pWOI4u1IJTcDnnfkyYfYJL9qi1oY3+/awa/8
	 pY89oc141Rnh8UDwE98nwh9ciM7uBt9IXOfolM/4ub3wrw6g85+B99edkIwbi9lXJRPrh
	 lxY3kK4ttOQ9284+zqKugWECED7g8AhB/+zJIkDdcI3MmLP4dVNegUaVn8fV5DRlPi/Na
	 W5/3sN/ZtOrVPR4kerWdKFTj9LrLJ5ji6bJKODHIpO1LrOKYIISZqKWMEEOl1man6lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jtime.net;
	spf=pass smtp.mailfrom=jtime.net;
	dkim=pass header.d=jtime.net header.i=@jtime.net header.a=rsa-sha256 header.s=ga header.b=P3pHNOzV;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D141606A329
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 15:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D141606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jtime.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jtime.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=jtime.net header.i=@jtime.net header.a=rsa-sha256 header.s=ga header.b=P3pHNOzV
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4334760c88.1
        for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 07:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jtime.net; s=ga; t=1797262548; x=1797867348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j19DrW2ltUFJAADjP8J6+4qcXNory84m833jukvjMC0=;
        b=P3pHNOzVm3I+LNMb5C/Vtt+YOAzlBBDqx3Krb1MCOeoPCPUuDjmF5RdFlMP5tpUwaO
         yzjiGf+NCGQSGqywUsE8w8dqS+p4zauv4rMALrydQjGNPocmwPbT/ADDqwzi5I7hEYQp
         Nf5yHZRvEeO2gsat2L7ztiirASZGWOwExRsws=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262548; x=1797867348;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j19DrW2ltUFJAADjP8J6+4qcXNory84m833jukvjMC0=;
        b=WeUxQtAwcX0Go3f6E/zp3K2j+TA9XemWxZUEE0Sh9Q0o74q7U9v+9QAhLxjcBcVzFn
         kamgHacGxfmVenAOKSsSxWHmte4DRoqsqaYwOkSMFoUiXLiIvXDbXyBj59+uv+Sx0+ZP
         n56iN3Oxd8ufJ203jtKWteW7TxzL1CZfgoqRyyabUP53LBs2VKxVz8fQMf8Kkc6oAELv
         97UV53zesvUQmGLd8dEwpxp25YhXnpW22vH6MkLXia9O4WmbbpYIRyz1JG8fUV2MWyJp
         9GAd8wZc5AArllDNsUDdguJoh1jvZaobaAGUnD1SHp3anqYna/2t9De5wecMvcolUkp5
         kXfw==
X-Gm-Message-State: APuU4Z/bwAr2cMLVBwhzuOqTCh7cpT+EZj2nOpXNCt88jejNFu4EkY9B
	jwRh6awONZoaT5o2adM1yIuy8oTnbij97/IWUT0WBuZuSsAw5PNYrP4/8wnD3Kb3sQ==
X-Gm-Gg: AZFdTZcZYY6A7RIeDZihdkFU4i+5vl4L38hmZaHjBW3NIIpc66f5Dw18VQElft6v47W
	qkhqZWY4962wdV0an7udRTgiXi9LoQvFNdcrzrK9Xvf3Ieij831Rw1tVhrRVrosDyBA9r1Rmukr
	Xvig6kq21c6vEgMT/iQDsGoqta1kHg7dNL6Qzo46MygXi7k9ZpiH5Nd5VzJut0JNF2U9cirvIzk
	TioEM15DVhuhZHW/4FRnWEGAI7zeQZN0s04StApt/rU1augYh8jh4rNGpp0cN/uFN+7lUCVk1mI
	/LJwbYDcZAKAnGdErW0u2+YIiSihKD3tjpBP9XzYGXWPLVxdjpcZ4txdqj7K69Bah8Poj1TZbXp
	mkevFireLRqs/J+HZQH4THcdXU4gIYzpQ8zJ4z2kmYoa4avmfNHzhaXYiDQPqF9s4TczSPed2Bx
	jCs+zVWqjC1kzYOTlANgj2r48OHndcW0KEx2xH3qaIRyAdv/LuJquYYPyA04sAug/ERJ3ByKWBZ
	arCfeLKmz2pIdT6aLqr/gxGpyR0cEpawPhEH5X3hA6uzaFgqg7K4fZmXDZtL8rj+bHRN29Yfx8k
	FwGmnf9AAdolg1knsu3zR76yKC7VGBjjs22OQyTPewNYF0NlbeEauVIcoYRC12ifUfDZ7cSmXiN
	XU93s/BOPz7Xt9C0C/wpH5EE2/U0l5tXAbeeK2vkFfgRdYq0e/8g4h0Qhw/IGwA==
X-Received: by 2002:a05:701b:458e:10b0:1b2:6eef:3f32 with SMTP id a92af1059eb24-1b6252ecdecmr4650888c88.37.1797262548219;
        Mon, 14 Dec 2026 07:35:48 -0800 (PST)
Received: from arran.guest.jtime.net (ai098026.d.east.v6connect.net. [138.64.98.26])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm23033338c88.9.2026.12.14.07.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:47 -0800 (PST)
From: Kazuki Shimizu <kazubu@jtime.net>
To: Sander Vanheule <sander@svanheule.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kazuki Shimizu <kazubu@jtime.net>
Subject: [PATCH] watchdog: realtek_otto: do not sleep in the restart handler
Date: Tue, 15 Dec 2026 00:35:11 +0900
Message-ID: <20261214153511.874938-1-kazubu@jtime.net>
X-Mailer: git-send-email 2.53.0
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

The restart handler runs after the other CPUs were stopped, with
preemption off. It calls disable_irq(), which may sleep.

Since commit fcc1d0dabdb6 ("genirq: Add interrupt redirection
infrastructure"), synchronize_irq() calls irq_work_sync(). On an
architecture with no interrupt for irq_work, such as MIPS, that
function always calls synchronize_rcu(). The grace period cannot end
when the RCU kthread last ran on a CPU that is now stopped. The task
that restarts the system then sleeps for good, the watchdog is never
set to reset the SoC, and the system stays up with one idle CPU:

  reboot: Restarting system
  rcu: INFO: rcu_sched detected stalls on CPUs/tasks:
  rcu: rcu_sched kthread starved for 6002 jiffies!
  rcu: RCU GP kthread last ran on offline CPU 1.

Use disable_irq_nosync(). No other CPU can run the handler at this
point, so there is nothing to wait for.

Fixes: 7d7267ae639d ("watchdog: Add Realtek Otto watchdog timer")
Signed-off-by: Kazuki Shimizu <kazubu@jtime.net>
---
 drivers/watchdog/realtek_otto_wdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/watchdog/realtek_otto_wdt.c b/drivers/watchdog/realtek_otto_wdt.c
index 462e8d0..0de3ca2 100644
--- a/drivers/watchdog/realtek_otto_wdt.c
+++ b/drivers/watchdog/realtek_otto_wdt.c
@@ -166,7 +166,7 @@ static int otto_wdt_restart(struct watchdog_device *wdev, unsigned long reboot_m
 	u32 reset_mode;
 	u32 v;
 
-	disable_irq(ctrl->irq_phase1);
+	disable_irq_nosync(ctrl->irq_phase1);
 
 	switch (reboot_mode) {
 	case REBOOT_SOFT:
-- 
2.53.0

