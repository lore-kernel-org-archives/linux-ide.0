Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904582;
	b=QWZuoA+zYF7LBTC/QEsjhl61O8bXsFQNBAE/QfxCvB9xWVKTDvQx4sECj+/pSFIQb9Fa
	 oKA6ZLPW13oJSV8PDjhCd+0qyy904oBgTJX6IQYIZq3u3UXe6bntkUGWIOjYHls32cbeP
	 OSn3pWC4UeBwbe6u8ccwjfi8/ZOYh/nZWFOJskld4IywLe6sONQ3OQYPiDGAWF2n6FM0c
	 mTicTIm/EBdXc0fV5VYfddnbGya1lR64FgoRs4qtXxPDntaGA25al3eW5Aq/ME/sNvwq6
	 GFCDz0IJ0P2ZCVit2vtvRlQWsbrK4QTeaW7YybmKPTZe8WLat6ud5JIdzbip15NCGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904582;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=40mMqo+H8g9HTyM4FF2vzqAIDlV2IbTkamrv1TG/KEQ=;
	b=2Ft4Nl87T6viKx2rQP84N0Z8U9f4+aXsldKeW/iEWocMYsqx/JD35Cxv7wlrNVd0wRHn
	 vcGdqFGJBgjP5m7p/CJKjhY1x9I++lG98x2N3Y2Ze6BiNH9Mj7Yuacp5F5/1R7vm5PerH
	 1LBJc5aDrY3PDTCnMcCFCWGpzstQzhTdww/cFHUlchyYz0BWg5hXf7o4RVgFuBoiWgh9p
	 1S6ar6uREGaMVVlCpeJs/7+VMXhTC5SF5wx9anJGJpbOHyW5TADJ4xGZ7BDUJ3hhYf9hJ
	 +v7+DMClx8KBY8Rdc2NKMM11dG7lYr+3o+3E5hpaX8yobDuFoX6VfBp/cE+qkQ7nNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V81vPorW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F1D606A337
	for <linux-ide@vger.kernel.org>; Tue, 22 Dec 2026 01:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V81vPorW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74AF21F000DA;
	Tue, 22 Dec 2026 01:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904582;
	bh=40mMqo+H8g9HTyM4FF2vzqAIDlV2IbTkamrv1TG/KEQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=V81vPorWpWHB3WGeaR83Huzpzzx4J37kzcnOvobHTsSB6nXOvhDu6nLbWulJI3iFh
	 bHKnnn4P2ybtrhmMRjXqb2R+72bEjCV2sdWrmcJP7uYL1jk5hDAHJtwQNmbvbYNYv3
	 F0TNZJAPNaUTxlRzb8clbK4yplnd+WTOet7dAlD512NHDKXKHePbUfR+c4YQzuIyUk
	 8iTBShn0alaT+CkYY2fbRLPvIKSzOgSnI89zcC2jAPHghRoaQHVh9dBo/a/gYP09Xu
	 i7236XbYCp+9swXRBhsEy3CexDLPj5xvjGOaiPCXWXRtzYk1gt6Ca5xJcqPyitJSaP
	 VIjZBBxuNWxVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6B0563809A0D;
	Tue, 22 Dec 2026 01:56:22 +0000 (UTC)
Subject: Re: [GIT PULL] ata changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219092338.145346-1-dlemoal@kernel.org>
References: <20261219092338.145346-1-dlemoal@kernel.org>
X-PR-Tracked-List-Id: <linux-ide.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219092338.145346-1-dlemoal@kernel.org>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/libata/linux tags/ata-7.5-rc1
X-PR-Tracked-Commit-Id: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 138acca0a50ed631a797a8ddc528e28aeeca8949
Message-Id: <179790458101.532978.2372540040867502137.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:56:21 +0000
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-ide@vger.kernel.org, Niklas Cassel <cassel@kernel.org>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 18:23:38 +0900:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/libata/linux tags/ata-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/138acca0a50ed631a797a8ddc528e28aeeca8949

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
