Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119090;
	b=oip7eyyd+olEmBpqeD+BQGQ2GZPl5jT8mIECiVgqRP63GWx1xr54l3XdDbkrjKokUra0
	 CnWXXSTHn1f+IHxbor4k1sCoroR1MeL/4MWmP/LuNvUi5UXvzG6EZBcJhB7VBxNIsnKCR
	 jz7o8JbhA6GCbUZS/X1K+K7p7yZI4BvDcv+qg6dcENLiaYUXoKZlRxW6EcFpu0Z+NGBZD
	 q4VKf2lpE+Jzguf0ZIeyqrJaH9EmAeFBPjz2bZBtQPQshi+IlITS/DE3QSJe0BD93nrRE
	 JuMZRfsC/tLAhcqbKHg4RPuhamluhp7oT/bI5yJPdR0/hgYX9lCs/uy335vew64e9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RHe73tiCFwX46h4MJIWEQBZv6z0BlPPlSnVraX+9FbQ=;
	b=mpgv0lVFXULiByYVVOeyUroof4/2TWOxZeagdCsyqzG+MDRgFsgRMVfWmyLyK1fKkd1T
	 e436YFHfb6AeEQN0J8ReLpjuQR4YZ7Y7tO9/PXsCfRndIzbH9+MNN72ugfI78cuBX6SRB
	 SiRcShgv/eSPKhWGq8RTfRPFyBFPK9GZ7VJehS6PrBuhJCEHY8fPR0VMF/SnJVkpksXk0
	 vqA4GR/tx+W/f5Un0wi3VLi9AcYR+GrkWxXJxe/dYM5jlmgD9APf7qh/aQqStAUE//Qf8
	 lVElmjgyZq+jpk+JIC4Y5tezbbcRrFswtUp9ZIsTDFjgE1uruPnNuj7IzwT6icVcN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0ZM14WS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E4D606A327
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0ZM14WS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A902B1F01564;
	Sat, 12 Dec 2026 23:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797119089;
	bh=RHe73tiCFwX46h4MJIWEQBZv6z0BlPPlSnVraX+9FbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i0ZM14WSd/YqZdHpeELAq5W7xJjDrIC/cFYf6cgMI6pKnzdWzXGwE2gvjJhqHoEM7
	 nJj595v6mk0oziTN8mCfNoxQdMKZujQmbhItGd09Qjl4PeqcY2ME7MYTJYbuUTtV4R
	 XfOxbPiP4jhszMCL9seBWX1i8jO6yuYt9ae9jsVej5uHiWsME85NiWfRI9LCxQeluB
	 eRSncIT3IwaOKzPFtNepWGRiNoCkxwd9Tf2NSt1hDkO3qz4lym7LZtt1pBLyuL3Eiv
	 hc0ZX0ZG0WMrJykwGLK4ZUhiFiJveCSeOVKlXWRY5WuA32IWmTGJNrjWXfejSA99Lt
	 lPqKiIkuz6S7w==
Message-ID: <sashiko-outbox-266125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/6] watchdog: booke_wdt: wait for the other CPUs to
 update the watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212233710.415874-5-rosenp@gmail.com>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-5-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 23:44:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: booke_wdt: missing Fixes trailers for non-waiting
  on_each_cpu()
--

commit d592d6800c8d91ed16b99bde557484d4047a48a9
Author: Rosen Penev <rosenp@gmail.com>

> watchdog: booke_wdt: wait for the other CPUs to update the watchdog
>
> The driver sets up, pings and stops the watchdog on all CPUs with
> on_each_cpu(), but does not wait for the other CPUs. When the module is
> unloaded, it can be freed while another CPU has yet to run the function
> that stops the watchdog there, and start, stop and timeout changes can
> return before every CPU has them.
>
> All callers can sleep, so wait for all CPUs.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

[Severity: Low]
This fixes a module-unload use-after-free and incomplete cross-CPU watchdog
updates from non-waiting on_each_cpu() calls.  Should this include Fixes:
tags for the commits that introduced them?

  Fixes: f172ddc61ad7 ("[WATCHDOG] Fix booke_wdt.c on MPC85xx SMP system's")
  Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be com=
piled as a module")
  Fixes: 6ae98ed186cb ("watchdog: Propagate Book E WDT period changes to al=
l cores")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212233710.4158=
74-1-rosenp@gmail.com?part=3D4
