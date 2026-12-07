Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614810;
	b=eZbto3oU0YcPNyfeVYVBxZ+0ZxRvW+YVSnWw2PTG1Oof18bHFZvZhaNuQEAAuJQTFPSM
	 Uz4okL+nWKzBx9pQ1fdGqrhq3lGKn3MVlYk/zlsZySVT3yZ3kQo66uLvuFFvaMqRzhGj2
	 kDWtGhvaZbDmsIyzILYBJehgGR34QCFTlKj+l7V5EdlTH+SjSficysZrKyRfbXhmmoxHV
	 UNw9pPhQ9SmKANc9RdtLceQz4eu+Ym5NABEVpfJfdL6Q8pytdxab3ospsRq3NrKG5CGMP
	 cp4HNReWQsYeeX0omwkO2Xw1qjoHp+7YV0y8tLYPPSnncxDEWQhcPpn04sLe8zoYJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wo2hm4HxWU+nCcjsUUI9SLGdpEMgUR9ZrBusmrZnJ6Q=;
	b=X97zS+9vQkINtKtFiDfIvM4ipC8LycBRSgcJ6y8Gpj4JztrT5+WVJdz7zWW1fHH/PHV9
	 MKd/hAgdG+4DcWRI+XUY93zy4iqajOmy91ptX6ut+AKv1zv/d3FLYPa2zqgFABJDo3f8P
	 QeklPLGF2BlPcNKJ3wKqShdzaBkVX9pjewM7/qzmMAKXPK/TJTrti/5yqVdrZfqOExp5u
	 fSPy2hp1NAzv5msdrx/s7SxwFZQLeZaFpflqSKDDYpfKSkeuMTfmXZgUwGG10UEBqPf2G
	 vc5ea5OHXdvwrEBZV72DJQdasfBakjRZCxwRVkhtkI/3ymIKQGXXy1hg28wqR3UMsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIKvmCMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551DD606A326
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 03:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIKvmCMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62B21F00A10;
	Mon,  7 Dec 2026 03:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614809;
	bh=wo2hm4HxWU+nCcjsUUI9SLGdpEMgUR9ZrBusmrZnJ6Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mIKvmCMzRxdZwBhA6dAG8v2+vi1K78Ixpeeknm7boUYWc2oXFOr1OO+o/VPwC5Reo
	 nt6QaMXQFboxGdsipYG8YtiAbjFPxXX7gU7cHjrIZJnRyKEtCZFcLdq+Hhs2PmvgbE
	 RPLdeBPueuTKMHeC4YVhQCoc/W9jx1iaY4CHfPqtpsGf3Pl+7TXaImgoVXGNkT7ETt
	 R7HXhcbwV8MtcHshChWR0Ym9/mRcCzZWTHn9Q+qDPZlsrqN2TJ+3Mq71WwilB+M86r
	 L5LufPmj+y380y9wYwyb9MWHFGiH/o+EsfB7k4jDCj/OdYQYwr3qEChgz04pqgRna7
	 lT7kM5HVrpWsg==
Message-ID: <sashiko-outbox-253226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: sp805_wdt: replace GPLv2 license header with
 SPDX-License-Identifier
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-watchdog@vger.kernel.org
In-Reply-To: <20261207033627.20742-1-enelsonmoore@gmail.com>
References: <20261207033627.20742-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:40:09 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: sp805_wdt: commit message inaccurately claims SPDX tag
  replacement
--

commit 411dc2394139e9062ca46eb262dc10a5bf811b3b
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

> watchdog: sp805_wdt: replace GPLv2 license header with SPDX-License-Ident=
ifier
>
> drivers/watchdog/sp805_wdt.c contains GPLv2 boilerplate text in its
> header comment. Replace this text with an SPDX-License-Identifier
> comment. Also take the opportunity to remove the (outdated) file path
> from the header, which is bad form.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

[Severity: Low]
Does the commit message accurately describe the change?

drivers/watchdog/sp805_wdt.c already has // SPDX-License-Identifier: GPL-2.=
0+,
so this patch does not add or replace an SPDX tag.  It only removes the
redundant GPLv2+ boilerplate and the outdated file path.

The subject and body should be updated to describe removing redundant licen=
se
boilerplate already covered by the existing SPDX header.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207033627.2074=
2-1-enelsonmoore@gmail.com?part=3D1
