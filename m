Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036702;
	b=Es3ibWTFF9JySe6ixeMwDEee8bI1hC0JWIhZFKJGteH0qf0a9tHS7PvCoKoZGBipxuYe
	 5DungeEkH8WTUHvZcZLgIP8wOU7bAn6iLjv6ZfeaDlOPF8/bPh+0PWqeCO/N7DLQWwNAX
	 AleaswWxLuYcdVefwTVWii1dAS2UHRDiCnrggRRZjQiS2Hf406y83sDeHl1FM736pkrFr
	 LrboaiawrlbWGxxaozWC5u/pRTagmPHiVW1tH/DrpkSsv0JOZtyII52/SpPzaytHDaFe4
	 XZs2yHEDBj9T9SbNBNOwYhxH2vNqDfM9542bd+Cd+oEEmFFedPauwxt9O/FuQq704Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=rIFqgf882FmrLIGf2XjaR/HcTbITqUZimM9NNrYX4h4=;
	b=W+31/7ebbz0GQ7G7iLoTSNFTrjgCLGDNQJyTakXd6egOG7ZCaeCDcxbZdzqERo0Cs8lw
	 Jhk3ER3hsBmKCUGjJGg4o0KXv0M513/hiSGZlzSSNWoPaq1dd6t9ZRBEzKIhJ1p1tfE+e
	 FaZlWQBtKAgY+ZcCd7C+7g+lXaAPOz9VpT7LdcMnJRNU4vLu3ufucjVUXahgjjRI0qmD7
	 mhFnzfnp9TMsHfSTZHKlqafl7XEev9KWcyOB8CQHbIH3iGc2UoXCg60SqV3HJIxwYU0Df
	 HGRg9yfaR9wp39sZlkMiJxB2953Ud6b/+Ai+z56enmnuIRO+gQucLMKDnfVfkJTYtqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imy72uOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E07606A332;
	Mon, 30 Nov 2026 11:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imy72uOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345391F00899;
	Mon, 30 Nov 2026 11:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036701;
	bh=rIFqgf882FmrLIGf2XjaR/HcTbITqUZimM9NNrYX4h4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=imy72uOszX24iLz7cP+Uts8zi/1nScK89zWJ+76z8TZJfcf2wzEzm2XLNYrrF2rJh
	 kmu2O1aptWvkfSNwdbuv4awdrAjg369L2BK/qC4dLzuSFd9k0sf9pbT6PwzIDSqhCp
	 MDehKetUq7cBkz8cJY20dsz5D0B1KX12d2ftiooPlDkBHougkyQDX1WAhebrmXvx1U
	 heJMrGcVWbQgpij2I4NVCJsIKTWev75DdhW8aZoLXSi/s1K/TkYLQskzR1seQT0L/H
	 egG31zP476gKnJCU8Q5FWvoivQETefoIyFs4LJtRqSvhIRShqekqw0++89NiJYxCiJ
	 auod4wRy/h7sA==
From: Niklas Cassel <cassel@kernel.org>
To: Artem Novak <artem122novak@gmail.com>
Cc: Niklas Cassel <cassel@kernel.org>,
	dlemoal@kernel.org,
	linusw@kernel.org,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vireshk@kernel.org
Subject: Re: [PATCH v5 0/4] ata: add missing newlines to error and warning messages
Date: Mon, 30 Nov 2026 12:04:52 +0100
Message-ID: <179603667112.4120742.307688220308175272.b4-ty@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127184228.185827-1-artem122novak@gmail.com>
References: <20261127181619.183139-1-artem122novak@gmail.com> <20261127184228.185827-1-artem122novak@gmail.com>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=970; i=cassel@kernel.org; h=from:subject:message-id; bh=2kiXZ+GfxztIKF/xU6uiDWGgxjK0oG8C7Q4bV6msZ+I=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJ5I0IceORvXp2RFRIrJPGGI+BrUWBmVt/W8Iw1vDnaN 2edzvjRUcrCIMbFICumyOL7w2V/cbf7lOOKd2xg5rAygQxh4OIUgIn8DWFk+Cx31tTSIJlBq2/1 nrlz9D/MYz/DnqhRGnZkSsDv2ae4Whn+e190Zp77MOzN53UXuwOmxAiYTFq15sW/Ur3OybImHzb FsAAA
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 12:42:24 -0600, Artem Novak wrote:
> This series adds missing trailing newlines to error and warning messages
> in four ATA drivers.
> 
> The changes are formatting-only and do not alter driver behaviour.
> 
> Changes in v5:
> - Restore the sata_dwc_error_intr() newline that was accidentally
>   dropped in v4. This change was already included in v2 and reviewed
>   by Damien Le Moal.
> 
> [...]

Applied to libata/linux.git (for-7.5), thanks!

[1/4] ata: pata_arasan_cf: add missing newline to warning
      https://git.kernel.org/libata/linux/c/05b02318
[2/4] ata: pata_pxa: add missing newline to DMA warning
      https://git.kernel.org/libata/linux/c/83b0d498
[3/4] ata: sata_dwc_460ex: add missing newlines to error messages
      https://git.kernel.org/libata/linux/c/1d28e4f9
[4/4] ata: sata_gemini: add missing newlines to error messages
      https://git.kernel.org/libata/linux/c/d8f7cc53

Kind regards,
Niklas
