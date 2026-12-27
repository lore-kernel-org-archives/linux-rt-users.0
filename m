Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404318;
	b=FRQh2zGMlI2dgWsQWM6C4WhpF93csjUkplq0c0tlZWowF33ySc2wj7jcoIOwHwtY9NrX
	 6FHRYxx4YsWBGOpzPmX127G/3PpQohTFKjRuoI6oWXlEhIi3VWAgb770m7ppjPuK/bjzi
	 hXZmHTH9KZlCuOkczFpGiZ6Isy/d0mJTCO94eSfraS+FR5D4S0zkdHDOsOIHqlUk2TD/I
	 bLxo5WyuVvbu6+8c381Y2teSbTip+6WqGVb4G0zPLcQuR8TquO/vOSwu5tfTB6ccVTyjM
	 M5X3Hmw2OEhxG3CAEyUcfGMf5IvNPxKWyzf1nq4bmQ5sSqnXXXyVyppXRdxdL3hRqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404318;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=P4G3/u/uhu71LD56gdCi0d98PqBdXRQLGD5HC1e68NE=;
	b=Kd9shnYG7Adn7fUfvNNmfAMGJk/Kc7xU8D2OCKRSwdKlHx9j+7rdwnya0X70jQX36MAK
	 V8gKfi+sVKvgEFF1QgWsjhqqTrMs0+d9+XwkWiaycQ1aLeZqmycWmbHhSvhjPxsS7yqIO
	 G+tCx7a8MgTHU3QU8EJQX7G1jbTUGAVElL5fRduil2UOjn6ITT/fz56eRt+ToM894i0wj
	 U4xPpZHEyEj6PY1msUkwI2ZQC53JFbg/XjbiiBtcW0S6ALDqQHvoTDro6FWcV2PinbYLV
	 7tDUcX0RrD84LA7e+2pvFgybDSmiwj6npz1Y5eIHkozrluy9rVJnBwom1CUvLpwKcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868DD606A31A;
	Sun, 27 Dec 2026 20:45:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038F31F000D9;
	Sun, 27 Dec 2026 20:45:17 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.1.196-rt76
Date: Sun, 27 Dec 2026 20:44:03 -0000
Message-ID: <179840424348.1671391.502311188857035870@demetrius>
To: LKML <linux-kernel@vger.kernel.org>,linux-rt-users <linux-rt-users@vger.kernel.org>,Steven Rostedt <rostedt@goodmis.org>,Thomas Gleixner <tglx@linutronix.de>,Carsten Emde <C.Emde@osadl.org>,John Kacur <jkacur@redhat.com>,Sebastian Andrzej Siewior <bigeasy@linutronix.de>,Daniel Wagner <daniel.wagner@suse.com>,Tom Zanussi <tom.zanussi@linux.intel.com>,Clark Williams <williams@redhat.com>,Pavel Machek <pavel@denx.de>,Joseph Salisbury <joseph.salisbury@oracle.com>,Luis Claudio R. Goncalves <lgoncalv@redhat.com>,Stable RT List <stable-rt@vger.kernel.org>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list

Hello RT-list!

I'm pleased to announce the 6.1.196-rt76 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.1-rt
  Head SHA1: 5db091e10e50bd218e3f70198b17426eef5e2aab

Or to build 6.1.196-rt76 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.1.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.1.196.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.1/patch-6.1.196-rt76.patch.xz


Enjoy!
Clark
