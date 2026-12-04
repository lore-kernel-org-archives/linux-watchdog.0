Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352281;
	b=Z6rUXPMbSJAKSDIRlrdC05qNqPotTaV2MUIvSg5WeSagHmOTzwfND76v42DTbpugNEcN
	 g8RMNr7KFws2f2uPcq/EaiQLzR2qAg8doLRvBU2sq5XX8ogoM5A4HPH8y4SbGiB5k/r2c
	 k54gzvbMLIYBa1bocOTorcMCFpvYd39XV1XE7O2BXnSgYhC/EN4a3r+soSfeZajRwWW56
	 tWEyi7Spb6K3SGmQnoYAwOnXuY7u/aWosvflGTZi23usv3ialBnPz1R6Cih5naN3W4zpx
	 f+CQx+3G/VdHxYSWSuriYMqq/X+CRMSRNfzcBMFksItMxklEQWp/gKEY7g/mLQxLXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jIH63wwRODkm9IBoLUL6ZdQHkR0w6/qNgo/HuzIXjNo=;
	b=e8s8EXUyTZAr7gwE2zwT/MRYgR6ODcG4VM8K+85IQG0PpWfM+LVZIYSfN+HyLIaJAafs
	 iaKPPqsMubDWvLoXN5WxV7mbsnZHVNY7zHlfJptzdF2ltocd9m3BwYq+uNj5Ok04hWEIG
	 AsWFijD8/NXUH/p7sMqkTMTSVL9eBiLa9kgYf+qrnSqOzH6Hx3DzAHX9sOlCsiHG1pbCd
	 IENIi/Lfiiu8WW9obeCrfWcLrNvIZCCRpOacSfZMuv2Ry8v/nNYsKOaXuhr1gMmpD72zB
	 9TsjT0t3aJUH4+bvni5LD691Tl6I2ZRcn1qUkxIGoGRasfwdJ+Hr7N0TAB0xRhj+w6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YemUZAvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD08606A322;
	Fri,  4 Dec 2026 02:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YemUZAvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66D9A1F00897;
	Fri,  4 Dec 2026 02:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352280;
	bh=jIH63wwRODkm9IBoLUL6ZdQHkR0w6/qNgo/HuzIXjNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YemUZAvgEojAcSrTu7xjDqjjvwEBZSMA6zOiuJjMq4nH7txAjdRREg50rPHltMrQU
	 2fbY/E9hBKmhBjEkHVnJHscXyCHrFgE7Zn36OSQ9CRd/qIkOV4q8cvHFcNeD03q3jf
	 3vHSqOdj6pGkekDJEeq2pfbV2amRjK3fcbH3BUY0Ld6j/2wnypo1xiJf88nvjItM5F
	 p+66K9oi4YWnAGApYuxWZdTt9ba5GX1SAXWuuajtc3aYmFYfs9fRF/d6+1lQ+JV5Jd
	 Q5mryYEm2uzHBhmQhWcn4D9SYmeAt8S8/A+Xxav7uw26qAhSEIn/j+U8X0hZPF63rF
	 dN8QRIPx0l0FA==
Message-ID: <sashiko-outbox-249003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for
 WatchdogException
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: kvm@vger.kernel.org, linux-watchdog@vger.kernel.org
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
References: <179635170533.74470.14039483594135636314@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:44:39 +0000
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
- [Low] powerpc/booke: missing Fixes trailer for commit fbdd7144cead
--

commit bffb052a3bf1c6416e89decccc24b8695ac2bc65
Author: Pengpeng Hou <hppiscas@163.com>

> powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
>
> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
>
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check excepti=
on support")
> Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception sup=
port")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

[Severity: Low]
The existing Fixes tags cover exceptions-64e.S and kvm/booke.c, but the
guards in head_44x.S, head_85xx.S, and traps.c predate both commits and
broke for modular builds when BOOKE_WDT was changed from bool to tristate.

Should this also include:

  Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be com=
piled as a module")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635170533.74470.=
14039483594135636314@163.com?part=3D1
