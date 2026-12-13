Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155562;
	b=VlcSavtuJO6aLR1hCl1NOWyjGgTlb5jT/LjB6MDZDTJxUwfif22FrQYhp/sFQwNlwdit
	 4gutwCy3FBVqaoWbHXSzy9L/b5Wq9URuGDQhoiap+Y3bAcP9SUUYihBNC6VTs0IIrlOu4
	 mT7NqDRmbyDUlZOQ4/2W1931vErHPlyTXOta3JGWtP6wGLnW7tMdXGy4j+kaaSZln7b+t
	 P4buiLV6jHa6t9lQAGmVkkMNsgDynJXyWdYk/1DJtiySpJ76JQmR4mgBfNVBXxVjAdwrH
	 vgU4599H/izR8t+U9bKqhzZz++HquipozDzIMDJsiNDcehvX8lTzXy/Tb+1GJvf4kgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
	b=y9FZ3OTtmnCoE0CIAAZvmRwR/X4//UAZUyNUitM7slD4dJsWOgcfcOAOGAl51exBrBde
	 FWrhGVMj+lyYvh6pO17mbd84Dxr9s5Y6EumGcW+Lw+jxvJh5dpj+7Ym+CiauklnLsA3uf
	 wHsgzMc433+NXwOlOd+5Y3ycl8wR8X0ovEUb3meGbxN3cwXmaIpKCXWxun1SoTS5liYby
	 YMH33+VUz0Yz/GBy82AZ6kSZRdKGAg3+ZZtCqnI3+ODnPleTLYqnHcoBlXfuxhjeHZQpf
	 Jj1JjQuxf6aPrf2iQ+iLAyysBoOAscz1ora00wYSW5LOSnKbDHTvfOpNBTgd0Su3h/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZoXIUE;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D5F606A692
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 09:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D5F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZoXIUE
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cded697ba49so958041a12.1
        for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 01:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155561; x=1797760361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
        b=UsZoXIUEQVu1SfrSj7k9CRpygsnkUgD2n0QEkhP0e15YZAPc3fU2csXopguk/OO7py
         /SSq9a8v9IoxQSQhWd0Xw37GyQumZCrA0rZBDBElo0yHBWhkBhVNv8TOBbi3MP5Ds6Zw
         Yj211yo1mvQHg6KPRCJfQOD55yquh2f9QC/FQANoccHvLk00P1IZBWq/eVSmCou1eUcL
         k9PZSQZB2sFclzEW8cNj0acCktc5Trkol5GuFJ2GUUspesYAFR3D31cbS5+aDsN+G+nZ
         vq0kK/d420yEHiMv55W7EAqkv0yoUmm8sfBxQmFjFovkaP0gNzx4R3Dwp6m62c68ZVFx
         Sy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155561; x=1797760361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
        b=cg4TPoEruFKrzsPk8tphB6Q71YAnjKT5o8okPJcYI2kBQZOIG0QdE+JkqDjQo5O7SI
         XKe1q46P3IBa1RB5R+wmRWHnaCRR8XSVyG48urmwUIkM/tNQBVkoZpULyicv9+2da32+
         gwc5KJ6x/dfn0+HEXy+RL1suHG8UCPK0unMURWvJj8CU32UxtEeNi5HTmKwlphAoMHrq
         joxJpHvE/gv8nhXOr2pVPs+yWVT/mPrv5ryfEQsUoClP3W1dsZzc9b0o9gz9xOXi3uNY
         wCXMesrRVufVWDR+mjqKuftzON5sBItclfhfoMquPT/8SVqtikE2lK2+wienQ0XhPkYs
         /kjA==
X-Forwarded-Encrypted: i=1; AL+hErHRWsSo2170009rzqV741L+SjDh/akYn4ufpjxlb4bGkvZdh/di1++cZGT6BdTn/QmVTgFaBRwxv3nAlqFzdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMT6q+VVeZCt7H7BLUramc99EU40PwqampSG1knNbatXG3Nfco
	oXAAsiULKady1l6xLdZm1QxHDRoMqYFiEa2oTBB5ouUZ0Ex5M+CKyO4d
X-Gm-Gg: AZFdTZfT6rfP13mLJmJ0U7SQaGxU3PwDbe05E7iQa2+cyeZr+kLY6tYUsSuCNoZ23lM
	q6HYquYldQuRXoe2E/5UR+ZZWq5AyMb+Pzmb0Yq0R2eI6erq1s3vrzCaBKvd/tNiFYJ1nB+1fRi
	c23PlcJ9uaD2cNHin3uribRn3rWj3wdRU0WaE7yah4DfyTloZFquvJv/l+13a+ByBOkfRPzcgTc
	kz+QcsKavyXfe4bsbtzCM9c948g4Zc2vpUnwIgEgfHEw2MsaoS7kgtBm528NCreQUuRozTu4I4B
	PMiaftBiF2VfCuF/r3kJ63ZWy3dWcTceAK3MAkN3WmNjYqT/eJ3LQsJ8Z0TIxFGBYwrYgKYQAnF
	hwR/v1Q69Yt3TDchTQTHxQwkhrhQAaote+q+bFtpl9E5kGYsFspkWdR16SqM8h9RL5x5i9z0TGT
	y8sBeOAzPZbtm6yRkY3HOPJAO7imZ6Y6hJzs8IlLYBDD55oVQduweDAeonXxoDJ5xy5IkGBnFDe
	aw2xbJIPKiFgb4wfKxmZmgTzXUm45y1lFZ8/gr0jsnNiKppy/xV5ksF6vKzRUF5VtSw9rKN6ytV
	JvnOSj9dfoLrSa4Olze9pzuP7axCiUHq6GTyJYqy1K9+4ZpFzw91rtwt4zA8N3plfEPbp8E/xyW
	COePVyOpzWHCbEJ2F4SSZII75dLLK0CNzhlnzYf5Q
X-Received: by 2002:a17:90b:3fcb:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b8e06267abmr2985395a91.19.1797155561215;
        Sun, 13 Dec 2026 01:52:41 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm11766359a91.8.2026.12.13.01.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:52:40 -0800 (PST)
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
Subject: Re: [PATCH] watchdog: pretimeout: Use raw spinlock
Date: Sun, 13 Dec 2026 17:52:24 +0800
Message-ID: <20261213082500.52338-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212072755.52338-1-shanshanzhang711@gmail.com>
References: <20261212072755.52338-1-shanshanzhang711@gmail.com>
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
Message-ID: <20261213095224.HourSXEUynn6852veyey9WD8JS1mXzr8TyMvB4znAxg@z>

Hello,

I am withdrawing this patch after rechecking the hrtimer modes and IRQ
callers.

The two paths that led to the report are the generic pretimeout callback
and softdog's pretimeout callback. Both timers are initialized and
started with HRTIMER_MODE_REL; neither is marked HRTIMER_MODE_HARD. On
a PREEMPT_RT kernel, non-HARD hrtimers run in softirq context by
default, typically in the ktimers thread, not in hardirq context.

The hardware watchdog interrupt callers named in the commit message do
not justify the change either. They use ordinary request_irq() handlers
without IRQF_NO_THREAD, so on PREEMPT_RT they are forced into threaded
IRQ handlers. Therefore watchdog_notify_pretimeout() does not have an
RT hardirq caller among the paths cited by the patch.

The patch came from a static-analysis scan and was theoretical; I have
no runtime stack trace or kernel log. The analysis incorrectly modeled
all hrtimer callbacks as hardirq context without checking for
HRTIMER_MODE_HARD. This also provides the discovery context requested
by the automated netdev review, if it reached this series.

I am withdrawing the patch. Sorry for the noise.

Best regards,
ShanShanZhang
