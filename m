Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373620;
	b=RWPDj6+GGtEatpF1eomZR46P3aes7ZZWHYP9DhaJp2UAj3uy0p8ikEl2fCzrWn66mHU8
	 aztQFALaPH5S4iDlLnvQnpQk02/BZMOeCmF08lFxdKFBJiTNs6vvyrC71q98Qt3ZJBRsV
	 B66JVqXv8k+82/aWeI77EqsPFVcFjaAvyINRzwukxlGhwf94JGFspRLsHV/nyxFHZmBLG
	 IEw8vc5pM8iib8HvjQ8UF5YM5GAieUDPoE4WUN8rJKwxbPaMhvuAPAz6+uVc7GZL9lNKX
	 ZeEyZt6nMjHQNJVQ7HKNG2DKPwdVF3Og+3shSEKSHsHWheFD2qCBdh/h4CaXkOsdQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OElogRMLR7+u8R2UDSdnKwAEXZRUucFM0LclY8QvK94=;
	b=JCUQxZZ2jYr+WM0tA737nDUqgZXIdluEk9Qrs7nelKdKA2GVNOdYKwujEQpwB3BuGZ9j
	 X+za/2vwFDO9i4rtLDzUzfAEnC24n5r6KT8NDc3kk+cp9crxik6m5GD8n01pI6Ko3xNhK
	 mhxLtxTcOpQPYZAI1JWa3jnO/ZX//7MUdX6RLzBAZq5VjnxV7TAX5PeOp8+hO2K9YMrwZ
	 PBAvNzHc2c0H0hvnwn/X1kjRyK2iOWU61x4EhkCjVZEVWVgYgBGDlP7ZzglqDn6NytIQM
	 xJYqF2dMJutVPLUutJ7iGyqH7fH7WFYsL/JrHCEhOyIO3xcGWxlvl1JMr+m90llncCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbDvhMHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DE8606A695
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 08:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbDvhMHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0BF1F000CE;
	Fri,  4 Dec 2026 08:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373619;
	bh=OElogRMLR7+u8R2UDSdnKwAEXZRUucFM0LclY8QvK94=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DbDvhMHp0W9nNIVC7k1rmV17PRXtT2utDLHZsOT+kyZPEzy7wwgd6YG4M3RLkP0zr
	 T0frdelHBgbfyQPFkT/Dfx2a5QqrVl5nRu7njvzCn4KDxJ8RoR2Kxd/ZgJkDf+KY59
	 f6pLQXuLfD5nrsoQSQWJ/z8OMCKUDCIHlbt1fOBQh3vUlaQWg/uj0EOfOg5XolMvgO
	 4wi/4TkYc6XflGru5jpfR5QF8ORcieLF9sRmUBUejMjm3n+g4/077U2ZwUBkYxd9rc
	 gzYFOt9pZeNfUNHJYytikeutZEZseORfIzLctUNlvQKwNKj2S+/aPsXuYuRSU28D6N
	 ZaxPaQyKkchVQ==
Message-ID: <sashiko-outbox-249409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] watchdog: renesas: add support for R-Car Gen5 SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
 <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:40:19 +0000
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
- [Low] watchdog: renesas_wdt: empty commit message body omits Gen5
  rationale
--

commit 1d72b12b96fa60566684eafcdcf6e015382b933b
Author: Wolfram Sang <wsa+renesas@sang-engineering.com>

> watchdog: renesas: add support for R-Car Gen5 SoCs
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

[Severity: Low]
The commit message body is empty.  Could it briefly confirm that the R-Car
Gen5 watchdog is hardware-compatible and needs no further driver changes, as
in commit 823a20e3c78b ("watchdog: renesas_wdt: Add R-Car Gen4 support")?

Also, since drivers/watchdog/ contains several Renesas watchdog drivers,
using the "watchdog: renesas_wdt:" subject prefix would be clearer than
"watchdog: renesas:".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204081949.3794=
-4-wsa+renesas@sang-engineering.com?part=3D2
