Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603405;
	b=lOd+JkkNegAukLswMJKlkHLzk7iyIMgUORaOuH9AElBB6IYqqp4NjG1tkxS0r4SSqhHZ
	 Zr9x6Z42YtLsDJkdGArGdyteZ8qNlpmTuYJ3foUBYgNV6mmsp9Tv6Cn3NId8R7S42KB2i
	 VJUtKTUbxW9Vv9HVK7IRleU3fQKZjYRTQhmt9T2J9ekXWkgrtdN0figCdURGVaec1OmCx
	 1NSD0WflQwMnOP71X17G2sXQ/7TCO8YevWtitUFNxAPgWwAUuLccDAeU93DmxxEUdvkQf
	 yHHbFrP07IX5NRjOtj2fb2RT5eD/A7mUFizk4x5oOvPKKONoejzlMTV+zE6IXu8o4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603405;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=FotuoYCuKMzvp/DjUgTKlo8UeWq7JM8j0Y6rdgzhPtY=;
	b=zkPQEPJ6hzM046lxtdUFh6XOsAW4Mxa22PPGVrIQobPR2NGhHSGzC1pyIcUb5P7a3Qk5
	 HwYOHstDja8prt2OAhHr5Bod/8YFd5LCxvXwknRWGDToUNKBtUtBRAdV8CEu5stQ+45Pv
	 IIWPwMTsXHzcewmYnc2yHe/EsmBAnpPtAIOgeB1bD3KV45SS4nEr+BfAUJR8KLjsAlLIk
	 Sdvwt+9RtD94xm5C835mqfMjbFbbvHRZF2cliW5Dqg1cPBZfZFhJnoxfrRPni2C+aqKY/
	 +/zdklCdfJ2ImkJvzpCvol417Bxycp4pFOc00J9XOSG0eCmF57i6wkbudN7HCnz9I3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RWntPfDo;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3588606A31F;
	Wed, 30 Dec 2026 04:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3588606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RWntPfDo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=FotuoYCuKMzvp/DjUgTKlo8UeWq7JM8j0Y6rdgzhPtY=; b=RWntPfDorFAXIjcxq/uJNOlPxT
	yXW2w047esV4eiJ+KwrOH3QfC26aI7hsCBM40HsJl0LQGGX3jMvsNKJ7xZ+eMzw4nxzR2Hqos0ZgO
	waduRUe9gF0CCmkBDXYixBYZxGYiaiJJZns4akoRdn5Cqfr406MqwE1SQDucmGCF+3lazf0bRx/ny
	0qTLgPHSZkTK8CooMiFtkJ72x2Tzdxs5t52uMWNwPktDcAwZIJ/LAKm2JZuX8hMxHrypj+csJ3yJt
	N/b4KdOZdXuxzdMqT/AxbsNqhqmKLbfI+hNB0HYpX43X1i35pzBTqm/fxWXCqpBr9UkKAlXeC6NgP
	LyKdAmBA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xiku0-007U17-0j;
	Wed, 30 Dec 2026 04:03:04 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
    Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
    Romain Perier <romain.perier@gmail.com>,
    Rob Herring <robh@kernel.org>,
    Krzysztof Kozlowski <krzk+dt@kernel.org>,
    Conor Dooley <conor+dt@kernel.org>,
    linux-watchdog@vger.kernel.org,
    linux-arm-kernel@lists.infradead.org,
    devicetree@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] watchdog: mstar: msc313e: add the M7642
Date: Wed, 30 Dec 2026 11:56:09 +0800
Message-ID: <1798602969.watchdog-withdraw.emfox@debian.org>
In-Reply-To: <20261210115236.7-1-emfox@debian.org>
References: <20261210115236.7-1-emfox@debian.org>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox

On 12/10/26 19:52, Emfox Zhou wrote:
> v1 added a second driver for the M7642 watchdog. Daniel pointed out that
> it is the same block the MSC313e already uses, so v2 adds a compatible to
> that driver instead.

The M7642 DTS now uses the existing "mstar,msc313e-wdt" compatible directly,
and the ARCH_MSTAR Kconfig dependency is part of the DTS v4 series:

  https://lore.kernel.org/all/20261226145004.5-1-emfox@debian.org/

so I'm dropping this standalone watchdog series and will not send a v3.

Thanks,
Emfox
