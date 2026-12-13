Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123613;
	b=kj1c5hLSuDEcnNO0z2yKnxyatEHqXejvwmf3EAv5tlnXPgYiJYtxkcH1tiHlpxAlMHNL
	 ySPqgDwY1qPnrCU/u/xREfKsc6XvKf4/J2HC9vviq+KrR2ByABQWZ5f2zzuo/c7SgAv7J
	 +MRJDK9LtRyQjS6q5qhHY3MIiygMIF5fVWBY8VlEYwTgunLpUIAJcs0Pe0hvHmmwJlKfU
	 fRwhxjcqayf9fIvBeLZfvWcTBMFxsiJIipZj84eteG/I4RSdQZ5g0JYtZy+x+1kxe5i/G
	 pKFGX29iaZvJaOOUxGMGahRwFfUzQ7YYs6o+/b0iXjChyjcOfDaa3Z138XC082TylTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123613;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=kPgPUwXTUQcCd/N6rGNplMMG/au8RiBJrc51k4drkJg=;
	b=g/X0cw4mHFpI12Esb/VmtmGu7v70bWfJmhY2ZOvaD0o/YUdbC0nw47e3BsMnWRqohBwT
	 6GZPbQMcxHbXvm2UUVq+cnj/xhtzCUlUkVYYqg6AvV+/pNwI+GVAUhkPtEG6RwuMWHdDQ
	 +Za2x1ixR9mQC5ddNnlwQMpyIVtwp7wrJCQQJABcF+IksheYimsRMsbKNtt7U3hM8yBk3
	 Rm+KRcIuSsoZBFvlXxUScmUhq7xqF18WLKHXTgwPZs2LUDhdalMuik1ACMbBjgJ2alwBS
	 093T9q5eWtmzouOygRZLxvgU7VNP2VKpjXoIQYIVZVRgwZ+EJ8rLCFzUTkd4soJ1LlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oyj4te2y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B95606A31D;
	Sun, 13 Dec 2026 01:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oyj4te2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287CD1F00936;
	Sun, 13 Dec 2026 01:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797123613;
	bh=kPgPUwXTUQcCd/N6rGNplMMG/au8RiBJrc51k4drkJg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Oyj4te2yjakYnO4giDX2Sfb2RJCfmzA6RdzKar0wFUxYKFc6by8nfE/LBVX+sqnMB
	 fV3ILhVzo0hx00TamBP9q+WRPM2NDheyOgxSs6YR0eUq9CzuzvaUO0Ozpz7osfAgnV
	 0LEqgmV2AvQ4pHvBbyI9yX3HYXINhg9W2/xcTCEERUWaD2DtEHcqMlLW17dY4FsD6U
	 +kSFsCIxboVqMohRB/tzl9L+2kSk0K7h6udMA5F5QbbQrq2vCQm1C0nySwet/cPkOr
	 ZI9O9qodqwBT71nYaDVvlBCDo4kA/VjeFm/jXCX++v6+E0CObqJ6ltMzGBkcCo4e/P
	 rIp0t6kiqC5eQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CD0A3808236;
	Sun, 13 Dec 2026 01:00:13 +0000 (UTC)
Subject: Re: [GIT PULL] watchdog fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261212171559.3870798-1-linux@roeck-us.net>
References: <20261212171559.3870798-1-linux@roeck-us.net>
X-PR-Tracked-List-Id: <linux-watchdog.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261212171559.3870798-1-linux@roeck-us.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-rc7
X-PR-Tracked-Commit-Id: 08569b1a0aff7c6b1fee91a94482099b293b136d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 239844758791b9204d574c61f67b87e9a08c6b43
Message-Id: <179712361182.1565659.11802724107214761442.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 01:00:11 +0000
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

The pull request you sent on Sat, 12 Dec 2026 09:15:59 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/239844758791b9204d574c61f67b87e9a08c6b43

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
