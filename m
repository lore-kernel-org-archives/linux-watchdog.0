Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904350;
	b=zxA7g+edwADQWPoLCxlzgVIwVlndaIudkMSLC2SuyF8cA22DrXfE8XW6pRgkDOwJ8pGP
	 FVhGp9w9r4yol5PkhdjQv/SDVhDrDcZGoA1XEi6K4nuVTQy6zF0SgVBb8GUOQjNQq7fsX
	 W97eloCtGMa06DmDae7QCZkd4Wnc9DjpJaEi0OtdQwlULFkZ457vEpMFB3QTz/ZwEKxSA
	 djaJRAYDnP6V3Qd1PehhiYxdrKQPZJD3yElPvYbuT2qh7Q8piRSAMR9YUPFLVBkl2PWev
	 ceEf3EbInM7ytJnzQ3Frk4y0YtIx3b7U1lC1Gxz2hl/xlD/rdnDkHw5IH1uVrZ2IyxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904350;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=MD87XWVVyt3An/Yu6omv1rPeKLB2RJyyfHOI4Rp/28Y=;
	b=OUogbCgjSykATzVqZn0ZT2rjQeBak1H2v6Gb3GMyVyMHiwEwyss7aPhW6IHGH9tCsAL0
	 osFeE+bunsPX0PcdB+ExTzHHGmKFoIP2LM5azI3I6Y1uyZ1MrvPsfzPReUT9jtZvElfsd
	 M5hdyMtKS7mmGwT5MYqjKawt2NUfqQdBgvuSceKPMdm3GGHG+/eV0985stAA1cjsXr2X9
	 duXilmxJm5k+JYj2M1ipB4LPRBQVUfrSg6aPvkB514qwbvylSx0yPF1rkpuQvOF/FFkP3
	 pztr8rTZuCfyHMr1BQacHdysMDl7K5mFRL68URoUHXhMFEdmZdG3EgZRYGybRJJ2uBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OXWi7/ys";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC7D606A333;
	Tue, 22 Dec 2026 01:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXWi7/ys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A73B1F000DA;
	Tue, 22 Dec 2026 01:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904350;
	bh=MD87XWVVyt3An/Yu6omv1rPeKLB2RJyyfHOI4Rp/28Y=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=OXWi7/ysu56BqWZF8qA5iQNba+h0vUmYs/B8obAOW4e/RoOG8sHXSRH6qWotK8kWV
	 97gwE10TbuWYBWD6K8mCB6D9SbMFnh2wHI+yo3l5ZaRl+4XHRwy8hodWDzO0kJewKG
	 5WbZwps67pGY3nEApEXjlVzL1WZ+n5QAmvuwJpbViSIQ4fCUSXvRxzTeDr601ai5eS
	 Sb/TyfCQmiVTCGm8uC8zLym7XDKXNiOqG8MpuVs9cjpLcv/gCJCCfgD28R+52HAYAf
	 QgLjxwt6a+DD0McZXzJiZ1xOUtIuzzE6fbYPFMMslMjSlNFFqdAz9UOxRKBiBHT3GP
	 07IFxTaQG2TyQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AEC3808236;
	Tue, 22 Dec 2026 01:52:30 +0000 (UTC)
Subject: Re: [GIT PULL] watchdog updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219004015.4016037-1-linux@roeck-us.net>
References: <20261219004015.4016037-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-watchdog.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219004015.4016037-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.5-rc1
X-PR-Tracked-Commit-Id: 679a863b3e2f20e25e510d628fc27b610d618517
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1aa643d05f86199a67b924b9b8dc6c2ba331ff18
Message-Id: <179790434877.532978.2189991420001779875.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:52:28 +0000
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

The pull request you sent on Fri, 18 Dec 2026 16:40:13 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1aa643d05f86199a67b924b9b8dc6c2ba331ff18

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
