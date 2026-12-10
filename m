Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873960;
	b=43hAiWYTdFh2dMeNa29mJw47Nee9xVh9wCGtXC1OgjqpvZYfUu0IE1/Plbh8I6eN+GcL
	 sxqLFl6Nz+8UAVKPXqC9ZWcfh8tc71mBeSXuXeUMEJcj1BHIddwMiMSYFe3YWPwKcemXD
	 7I15J9hJJpN0+2zJJFn6pqWSFJ06C/Ze8vhH33RM5G5132aq6Z3N8UIhpuJ3bamLOUgni
	 iOBUIVR/3d5F4FAbMTGlpKn2OH79F1FX/4/qje7JQWzDm3JMvpHXjAUh2EROtQfU2ce9p
	 hEK55S9ADfQY2aWdl75vWciJJid9OVO5m0dx6WbfYc1mkbkUCFyWNUHQoFkK5H0zBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vdvX092iZg8uhIOrXctLKWKt2uud+bjSIXbQZJOgVAM=;
	b=Y4piOpABR/YayOBwd3EG+ZHOPcnHdzRkLR9D+p0fccp4DAXCQxD56MyuQZwwx9LQF5r2
	 kXR9aq9FsIZq8jCYXMNvSfE4p2mW9lzbxBja789E/h2BgeLpvD5Odki0wetavMfvaUUDf
	 jbO5c69so7YUucpO7dB/RHmowkDrMe6qqXfLZEYLJafVWVs4RKCP7ntggN8aZ26Stfssg
	 L08M8uGOPe0xbYrod4VP3lBQv9aRZc6qSPMGRHXkWG8LAe2DbZPeLl9yCN54x2M+6zDf2
	 6Ue/Yp6oB3hbvKdPYmuUzx4/ggVIhtR/1bD7orm6mraADaDKNGyorJ32iAmQHYn8x6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMNfqXSz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C04606A31A
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 03:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMNfqXSz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C9D1F00A04;
	Thu, 10 Dec 2026 03:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873960;
	bh=vdvX092iZg8uhIOrXctLKWKt2uud+bjSIXbQZJOgVAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EMNfqXSzvQjjgPK7kC8cKqqwubIMwel4AELQggSdiBDjU6v2VlXDzXTv4ju0EsFfB
	 ++7XENxBo1eWr2Z6usLRtHiRYwgVw3XKzcvaZvmXWWgcV0c2rjg1UpXXTcDZUXQ+5B
	 hc3fdETX3z0Dz98NKLfEhh7mKFOpTQgNyfNBf+CebsOMnvRVxuhV8aWQqRf22f0mog
	 HC1ro+4g04YxN+iWtS7Gzd5GYLrEo0tdQfsga9uUtvRBnxGkADEBrY4orSnSXFduTi
	 YqQ+jLSii9ulshE2Gsb48aHOM27vXxkNtgzfao3lg6MEHYr/IHF+G3UJXhjbX/iR9W
	 RtjecSr3pTZBw==
Message-ID: <sashiko-outbox-260097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] watchdog: ath79_wdt: select OF and COMPILE_TEST
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261210032653.175241-2-rosenp@gmail.com>
References: <20261210032653.175241-1-rosenp@gmail.com>
 <20261210032653.175241-2-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:39:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: ath79_wdt: commit subject says select instead of
  depends on
--

commit a3df68c0fa79afd95625e5afc7ef9be135ba21e7
Author: Rosen Penev <rosenp@gmail.com>

watchdog: ath79_wdt: select OF and COMPILE_TEST

This commit makes ATH79_WDT depend on OF, enables COMPILE_TEST on all
platforms instead of only ARM, and removes the CONFIG_OF guards from
ath79_wdt.c.

> watchdog: ath79_wdt: select OF and COMPILE_TEST

[Severity: Low]
Should the subject say "depend on" instead of "select"?  The Kconfig
change uses "depends on OF" and "depends on ATH79 || COMPILE_TEST" rather
than "select", which has the opposite Kconfig semantics and contradicts
the commit body.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032653.1752=
41-1-rosenp@gmail.com?part=3D1
