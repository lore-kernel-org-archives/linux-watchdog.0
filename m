Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060485;
	b=kLHd1WV/uPor6da9X00YJzoEbGa5lgc0pcctcpBuFWzFVxxNPYF2pgT06vkk3OOnuk9F
	 8Tq+Z+Bg5a8VejYb+FhoUtF8D5LdFgO0eY+ZeoeVZ/pmidPibFYVyHU/dB1XSeGI2p+PK
	 2iLVH69G0j9v8ownpIBCkg/b00HmkNHyep27ClWZxDVq9I7Y7Pj+4kt5iE+jHsPvg5pA9
	 C7XyPpvzpDo0NOlHnAfiKJT9WuVsBMZXPc7pg58CWgeF6s80OoEFcy5edll8Xyn7Qvk9Z
	 j4ruJHFeEGQ5lWI74i2s3yMS+KeVG0a2/jWbM0npB+55W/dM0UtGN9lBN0R6R+NqUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QsjYWJlb+gPe6H+SX08W0/QC7Kc5gcN9DBvXR+RiuEE=;
	b=iH8TIsX0Z5zZOGINuWZfj6TLYtf1yXXGjn/i3QVL34b9zHRUsCDluIq90q2hnKi4b3pk
	 cws1nI8h9YP1Hq1xPF4+HNKV80iWNIlZ5ZgzZjJf+8OJPuGHTYrZSp4MDUxaXZ/xYF92N
	 IHeJ9joHdxXlQ8U8/TNHl9aqwsl5+BmbMqqpCft7VRmidBgSyHY0R43S6mecer4R8GmFF
	 zhfuhLy8hNKTyLZjYc+zuaXPLwfEUmmBs/2fI/OLvQBlGRcPysfbo7lanzMjpA4TugH56
	 g7fxE8SBr8tp4xlyU9YA4f3g98K6VOCCxuLFZCa8CtLHM/Vwr0EjNyZlXTUSELC8KTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZCQ5OAB;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32596606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 07:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32596606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZCQ5OAB
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0464dd6b6so9379715ad.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060484; x=1797665284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsjYWJlb+gPe6H+SX08W0/QC7Kc5gcN9DBvXR+RiuEE=;
        b=SZCQ5OABlcDGOF3+TInDC50sE1EPflV/hg55ur5rARjpSnQBZRl0GvBvV0d1lDOECb
         fH6hckoOcMqq1BJFzM2JAGOg9R8VsFJ8E+mtk3iY7atB7aVPIXE89FA0tfSRQFOcdMtS
         Gg+/uZA3U0XWHYO28ptjrS8db/vLWNOgfUUkxk/wsLqlxf3nqbSGtfoRLDp+ZtceYQpP
         CkIg7KHKf5VrqLzXS1mcaS4o1RD/HWWVeURBofMunqwyOf8muhkQ2lgrpUrl1lf3ETNA
         PvdhvItc8rbGlA/oXH/ysXuMD/J3Pcd8RY0ga/3IGH+kVl+FKAsrlnn8YYlzUtsvXHid
         FbeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060484; x=1797665284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsjYWJlb+gPe6H+SX08W0/QC7Kc5gcN9DBvXR+RiuEE=;
        b=1B46tx99ah5D8+a3j4h5DxKtlJuWvWBnjqHg5RdoQkcSU006h/MmKcbNsPXgAQBpGU
         6D0g8QnDJf1UxVz1j1HlkTyIFY8NPV94C+LxT7MaJ6eUo8RDR2+mjqOxfUgqFmbVGP8K
         wP2nbd64keH428Q3jhoCsoUl4P+b9caBCSp99sWcrxSKl3ZwuxFW2p2UvZWOqhqRWP3R
         cj3aZEUSE2Sfpg2kgyEt7I6Zrsyn99yqdVJi/q6azN2emU3hrB6GN+5LlW2zu89beXgp
         pl0NdDU7ZrCPGxMtXblGYANn5m/LtgbPGCIh0rdPdY3PvfqXXD14O4vaIK1q4yGELAr0
         f7+w==
X-Forwarded-Encrypted: i=1; AL+hErHtZlK+Geo4jSTInhSpvhLc8x86BnuqUAphYaGze7/m9rhLKn7HogouYXlS758TithPTehgMHTrneCYEsnUTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlbp85gayWN0EH8X6dhXQYvVLjvTRNwTP5/nS4HuI+bS7k73WX
	rtPyjuEQqOiI1veHneMg0c7ViYrDuzE3sfTm4ovvfMh/kNRVszdpTaMx
X-Gm-Gg: AZFdTZcH9RLYIx1s80cWM/k4oCO2FYFVLthC0YOL8jnjtfkRk6slFQvOiaACdNkYw1F
	WoAnh332vqPfuy8EZJJjAYnCoIkulPtgq0HfuAPaZurl/MhrLJscoWVot9FH73gSQmBkKUsR7E5
	uvATgw1xVYRB0P9yD+aZyCtnd9vWqH5xN7K9x1AHXFUWX4CqRV7dDPI6zDQBtzc/kKNZ8HrKpMb
	BNF4WctG1KrJzrA9NPpAnBOuF+yLSHJZ3DFY5ZVsYYPjtdEQLTnvNM1nxT/a2EG6bv2Ibo0j1U1
	yo2yZGEG2xaiDNCzPB0YuIm1Ss/Yu9rU7ybw9fkuRJhof7nl4qkvVEpT6OtdIY+WehoS4vopYGK
	+3m16S7qeDi+WH9Vkp05pBjtImeOT2QpxMrBU2CUm3H9nE+DFoxjqtY7nJv09zv9MjOmFSPyGWF
	eizjCF7rfbSjStIary3us8hU24s0kjoq57pXTP8kOz6vvv3X8hK4t9ELjfOZa6YYy+eK2lpqHoY
	1VqalYXTPGDN8xakL6FrR/D/GA6rri60V1P4hXoLXXGn6Ys9h7b0kqtNjrrFA9t5J5r0wywM9ye
	g8BZkz5KlViIOQVNbuNc1sEdABXnt+eS0gCcib7Cl/VV8SpBkD+oNxi7l2FinyIjSplT5xD64yK
	wDleh9zW5veiV/cZMRHd++g==
X-Received: by 2002:a17:90b:442c:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b8e9fd8995mr90375a91.16.1797060484463;
        Fri, 11 Dec 2026 23:28:04 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4adc301d5sm313645ad.23.2026.12.11.23.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:28:04 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	baijiaju1990@gmail.com
Subject: [PATCH] watchdog: pretimeout: Use raw spinlock
Date: Sat, 12 Dec 2026 15:27:55 +0800
Message-ID: <20261212072755.52338-1-shanshanzhang711@gmail.com>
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

watchdog_notify_pretimeout() is exported to watchdog drivers and is not
limited to process context.  It is called from hrtimer callbacks, the
generic hrtimer-based pretimeout support, softdog, and many hardware
watchdog interrupt handlers, including those used by aspeed, dw, imx,
keembay, marvell, mediatek, npcm, orion, pm8916, qcom, realtek,
renesas, sprd and stm32 devices.

On PREEMPT_RT, pretimeout_lock is a sleeping spinlock_t.  Taking it in
a hardirq or hrtimer context can trigger sleeping-while-atomic reports,
stall the interrupt, or block delivery of a pretimeout event.  That is
particularly severe for watchdog handling because the event may be the
last diagnostic before a reset and the selected governor may need to
log, dump state, or panic.

Protect the governor pointer and pretimeout list with a raw spinlock.
The governors only log, dump backtraces or panic, and the protected
operations are short list and pointer updates.  The raw lock therefore
matches the required atomic context without changing non-RT behavior.

Fixes: ff84136cb6a4 ("watchdog: add watchdog pretimeout governor framework")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/watchdog/watchdog_pretimeout.c | 34 +++++++++++++-------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/watchdog/watchdog_pretimeout.c b/drivers/watchdog/watchdog_pretimeout.c
index 02e09b9e396d..9a61dd64bbd3 100644
--- a/drivers/watchdog/watchdog_pretimeout.c
+++ b/drivers/watchdog/watchdog_pretimeout.c
@@ -17,8 +17,8 @@
 /* Default watchdog pretimeout governor */
 static struct watchdog_governor *default_gov;
 
-/* The spinlock protects default_gov, wdd->gov and pretimeout_list */
-static DEFINE_SPINLOCK(pretimeout_lock);
+/* The raw spinlock protects default_gov, wdd->gov and pretimeout_list */
+static DEFINE_RAW_SPINLOCK(pretimeout_lock);
 
 /* List of watchdog devices, which can generate a pretimeout event */
 static LIST_HEAD(pretimeout_list);
@@ -69,10 +69,10 @@ int watchdog_pretimeout_governor_get(struct watchdog_device *wdd, char *buf)
 {
 	int count = 0;
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	if (wdd->gov)
 		count = sysfs_emit(buf, "%s\n", wdd->gov->name);
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	return count;
 }
@@ -90,9 +90,9 @@ int watchdog_pretimeout_governor_set(struct watchdog_device *wdd,
 		return -EINVAL;
 	}
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	wdd->gov = priv->gov;
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	mutex_unlock(&governor_lock);
 
@@ -103,14 +103,14 @@ void watchdog_notify_pretimeout(struct watchdog_device *wdd)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&pretimeout_lock, flags);
+	raw_spin_lock_irqsave(&pretimeout_lock, flags);
 	if (!wdd->gov) {
-		spin_unlock_irqrestore(&pretimeout_lock, flags);
+		raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
 		return;
 	}
 
 	wdd->gov->pretimeout(wdd);
-	spin_unlock_irqrestore(&pretimeout_lock, flags);
+	raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
 }
 EXPORT_SYMBOL_GPL(watchdog_notify_pretimeout);
 
@@ -136,13 +136,13 @@ int watchdog_register_governor(struct watchdog_governor *gov)
 
 	if (!strncmp(gov->name, WATCHDOG_PRETIMEOUT_DEFAULT_GOV,
 		     WATCHDOG_GOV_NAME_MAXLEN)) {
-		spin_lock_irq(&pretimeout_lock);
+		raw_spin_lock_irq(&pretimeout_lock);
 		default_gov = gov;
 
 		list_for_each_entry(p, &pretimeout_list, entry)
 			if (!p->wdd->gov)
 				p->wdd->gov = default_gov;
-		spin_unlock_irq(&pretimeout_lock);
+		raw_spin_unlock_irq(&pretimeout_lock);
 	}
 
 	mutex_unlock(&governor_lock);
@@ -166,13 +166,13 @@ void watchdog_unregister_governor(struct watchdog_governor *gov)
 		}
 	}
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	if (default_gov == gov)
 		default_gov = NULL;
 	list_for_each_entry(p, &pretimeout_list, entry)
 		if (p->wdd->gov == gov)
 			p->wdd->gov = default_gov;
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	mutex_unlock(&governor_lock);
 }
@@ -189,11 +189,11 @@ int watchdog_register_pretimeout(struct watchdog_device *wdd)
 	if (!p)
 		return -ENOMEM;
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	list_add(&p->entry, &pretimeout_list);
 	p->wdd = wdd;
 	wdd->gov = default_gov;
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	return 0;
 }
@@ -205,7 +205,7 @@ void watchdog_unregister_pretimeout(struct watchdog_device *wdd)
 	if (!watchdog_have_pretimeout(wdd))
 		return;
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	wdd->gov = NULL;
 
 	list_for_each_entry_safe(p, t, &pretimeout_list, entry) {
@@ -215,5 +215,5 @@ void watchdog_unregister_pretimeout(struct watchdog_device *wdd)
 			break;
 		}
 	}
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 }
-- 
2.43.0

