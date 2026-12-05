Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505363;
	b=ekHKS7aLSklQj9HXMlfX2zmNOE/RbvswavJYYrYkmHwM4BX7tRwZ5+Wij3iqF5Dj4/os
	 RxvTmiNicMtxlnVmB3VZSOnDQrfB4hunaPCCjkLLXvdauZM/1APOEdmGW/XCtekRvgWE2
	 1y4QlVRlLLkrzZ8sDtSxh13jfNVppR/3Z4netl1ybdItINKNJ2FYIrbzLFrERqWuHPGpy
	 RNWI8UScsSfIjANfU0wKMF7nfNUlZwAI6hUcnl9lN0HHv22YkSTblT+ViN9Z7hkELb96M
	 9Hz6jKYOOcnNZJRRXA1w5Bk3vmpWsbEzbMPH5TvP8QCcjEjku/W1OAWqXJVoZFwy6aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505363;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=DEjtymAnp54lOAdyLVYR9lLFV66oqrMdfWuuKbtqZ3Y=;
	b=pQKJBUHor4sMwa2XgHn9f15q25Mxr/+zflST/u9mNe6PWT3bCeoaIXZSa5FfWkOLHrKL
	 YRA+e52FWuDO1sg6p1jlMZaFMqJeviMIB9XP77ZaMPlTb3Zc6bgPS/KdZi5YKdiut44FQ
	 0XcXS46D09thCngWND54VuJlublMb/K2QvxX2H8e8KYBXd9XqafKuavioQReelNiPkgO4
	 YGk4ygDQgiXVV5fGYPV9LbgkQdGpaTIAJ+QxdVv5lIaGiaUs6e3ePoKqMF+f/FE+1BVUy
	 mcLtxnpNTrRL4bKJN0qqN96SUfEXS00derWlVMa4JypeKZjC5ieiCoVHOz+xSPAXsHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be5lOaly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E40A606A31F;
	Sat,  5 Dec 2026 21:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be5lOaly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6411F0092B;
	Sat,  5 Dec 2026 21:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505362;
	bh=DEjtymAnp54lOAdyLVYR9lLFV66oqrMdfWuuKbtqZ3Y=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=be5lOalyZvd16BpI+Sp/7sj0BHLFUmceScMR4PCVVORteCexts5FKDGA2lFdlP/Pe
	 aDM6Y9o3kiya7VTRdinZ4InYpX3xhigl0O2nZZ6NuRkVmUijJZ+2cu6rKp8PjLtz9a
	 TovqjMI7Fknfokhln20gR+LsL2qUXm/nSckdfeaEZoC/hCx1+orLXlxRtaE4bWrc1Z
	 /3uD3U9KC8lX/ZsT6eY20XMepO1aYzuJYonCYO1nKZSgIxVaajCXRO0BC/zs/NPswU
	 XT5JfO/aMRpyd0V0hw2uFwOYEugMnrxux2Co//X16O/EkGryCTeGYM0nyigjSOSStm
	 7p3G93u2UkT0Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B0D3808236;
	Sat,  5 Dec 2026 21:16:02 +0000 (UTC)
Subject: Re: [GIT PULL] watchdog fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261205185201.4018247-1-linux@roeck-us.net>
References: <20261205185201.4018247-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-watchdog.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261205185201.4018247-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-rc6
X-PR-Tracked-Commit-Id: c1d35f712ec3984389b44e518576c845452bd818
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f53e8e163001a00dcefbba0811a91df5d033118d
Message-Id: <179650536143.2352854.14941206328574479292.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 21:16:01 +0000
To: Guenter Roeck <linux@roeck-us.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat,  5 Dec 2026 10:52:01 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f53e8e163001a00dcefbba0811a91df5d033118d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
