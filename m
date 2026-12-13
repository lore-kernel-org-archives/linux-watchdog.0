Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155542;
	b=R/J/0ww7t9wVyjU9gWey171VOGP9tu01XLa6FKDbsiYxMQ2KeeF8MUjM3fz55BvQ3YeX
	 SRyoZ43RixlHabEmidNAybswOvQ/vzeVQVGgIe91nWO6WLoMj37B0K84IXuIjZaXnMc8V
	 0i0PVRjkqMagn3aKkVQkfAogTAk+w9nRcSp/8fBblVvlxTZACSFIfYJ18frAmaTBCCJ/c
	 kLrDdW+URyIGJ6olL5OPf4ruykSOAr50lxs91sGszX8ehBbRYk/vtVNjh9O3suNUBr/RI
	 SgROlHVNr1CR6hc4nHcAB0zS9FDMrCaThf58t+D+6uDONTm5H9m5tOYqWKQOGqpshOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
	b=LV7FFn8HfBTeMHVVrKkkQydOGi0tCYDSTYsjwgL3JjzVz6zUlnHNWhJst7DGhN6TOICQ
	 SRPuLNNmQxOaAfnEWU+lmvkLVutbEEvdAd0NQLyzMU5J+aeBN31qz1RH0/L40YTTPYDXH
	 4e9CjfWBXFJodPyjVoVbUB73gduaUmFAAd4S7QwFjKTEGTeoEZhSqEVgRswDNb76PH1WV
	 cIC1MH0TbIdH4LkQ6+HDNps1V57zE3SQiVXzqTdV6BDvphLIECVw1/UoOwAwhlB8ZJctJ
	 jzhF9yJ3YPEv27LLh2tArnGXC6U7krwInwjHkAHBAmd+bgSmYlWt7bars9cbfOi976A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzRWAjPI;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418D4606A33F
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 09:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418D4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzRWAjPI
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1221106b3a.1
        for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 01:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155541; x=1797760341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
        b=qzRWAjPIQOY3FpwXNtZjNeGH/tJViDAI1AYeq+cSV8dYh3j8GxLAnhoQ+zw7fm1xVc
         pUOn/ZIgsKuWP6fauTMKfNLxzxu6P7Iqz3ps5Bahr2HTzyra3+ZJhe1uFQvYm7DyCNtg
         KsEC1eBbBlgEtLdTbyd6KgGvm6ti3ppXPPl+xTtMJ0JPgeztImTkyXUFhVEMs6LaCUx+
         WckoE881s2VhXboiV/L3KGJgIvFnXm8gRNlPNmJHB0hLbgw4Pzccw0Yf+M3lNu+/M2Nm
         jiDgRZZYOEj7/BqU9en27Vl+XE5OmId+Sh9B3XWLOz0GG4HJn2ISM3nrK23/HPmrIYw+
         wtzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155541; x=1797760341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
        b=FWLPKy+l5+++WldTIiF2G0rAE9QF6/oNh0oj7ZBQJRKhs4ccT2hYhDNMje7MskfyMB
         DL1GmAteiKzl/wYEs+HE7JObUUZU0w9PXJzS01MQheC+z0kFzoZMHLWWy0Bf7FnYB4yR
         T+WgsEwMM37Ll2ZKrbSxKzr9fK6s9JOlcsfDUYVhWOVT7jKiUC28BCCHcEtv0NYaNSG9
         ng8rGWfbknMjT4PEA6zQ3mIVSskBwXmtZtq/bl8WMk2gLdDOZMJcqEtbZJ4fzO93TiE6
         ffM1dEh5ermYg0E0l6wrcuPFoERf/kbPgaGQJqppDd2x5LSSr9DH3Q5hF8qa8rsmJgUz
         nipg==
X-Forwarded-Encrypted: i=1; AL+hErGnEH2mX8RZ85Q3tPxjDxQXqX8Qa9EewbJ3x5M0uNZfXLnL7X0o++kwMaDDUyM7mJbWmM4E3rLSGkx6JrxmNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiVHXh+Hgj3YGg3o3sUmeniAXK2zdJj20hAqKwxrH5Er4oXSFs
	fudx6pAnN9iiX78u31durXzTHAv7QS4+jm3l5ye1x03mEOVeYb6Wx4Kk
X-Gm-Gg: AZFdTZes8vjmHo9fE1kRtdyV0kyX2EGHK9e6WFYXx3T59XSroB1vsTQiDuNvDhQi9p1
	+KPi0MNbiFQvcvvRPsgDvCo6qdB1RiYnlyqpiVfyXp3hynsxAx/QPeB1Y4rUEno+52C0mpcj2bS
	FJgG6dDkjC6+pBTyhcPKfufWRvEys+nPG0pDObMPxMGFScuRw3EvvaJHlR61y8lmvjMXVH++vcx
	0ctXJI0hfa5/BBVHPM8aJA9qIPCxQFucUk7aeOw/lfpVWq+gL/NiPjowbLzgA1BcaHo/ztJvZDZ
	qCDQiCbymf3znBT7YNGt8ILR53PNpf5ve+ulLH3I7q7pE8dHMHbZcppUd0ytqZTal1ZqpgHBHeP
	R5koPLeU/8k4Td4d3R6xHfKZSieG+maA7kZZAJx5/JmiNwX2fU2Wul5NFuxnziG/GMnVBA5qLdW
	uzO7k7mv9w5R4cw8dtCcFAwMBH/fdq0w6rdkV4iJi2osIshZq/0KN2t8pNcHD9AezkHoomoLd/y
	RSU6ur6MRK0KHCUtf6gkOG9Y1dt6zmcC7UQpLqNckmm7qMO5CWvMWmQ8c6/LlBr42QtTbtJ2i4K
	vWnf+i9C67gy/lYnE081wu/mpY/mSCtJW1Tzqq0RiNL7dgC3U6IP6PqSkWoddJ8PFSYeWBb2znO
	w4wJu+vA4IQExDQc/uHA=
X-Received: by 2002:a05:6a00:4091:b0:8e1:cee3:9c3 with SMTP id d2e1a72fcca58-8e981463e4bmr2800265b3a.4.1797155541062;
        Sun, 13 Dec 2026 01:52:21 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm1232755b3a.34.2026.12.13.01.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:52:20 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: shanshanzhang711@gmail.com,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] watchdog: pretimeout: Use raw spinlock
Date: Sun, 13 Dec 2026 17:52:10 +0800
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
