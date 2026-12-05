import Round2uBatch2417Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2417G144 : Budget r2417Packed 2417 r2417Den 2304 16 1 := by decide +kernel
private theorem r2417G145 : Budget r2417Packed 2417 r2417Den 2320 16 1 := by decide +kernel
private theorem r2417G146 : Budget r2417Packed 2417 r2417Den 2336 16 1 := by decide +kernel
private theorem r2417G147 : Budget r2417Packed 2417 r2417Den 2352 16 1 := by decide +kernel
private theorem r2417G148 : Budget r2417Packed 2417 r2417Den 2368 16 2 := by decide +kernel
private theorem r2417G149 : Budget r2417Packed 2417 r2417Den 2384 16 71 := by decide +kernel
private theorem r2417G150 : Budget r2417Packed 2417 r2417Den 2400 16 34 := by decide +kernel
private theorem r2417G151 : Budget r2417Packed 2417 r2417Den 2416 16 46 := by decide +kernel
private theorem r2417G152 : Budget r2417Packed 2417 r2417Den 2432 16 32 := by decide +kernel
private theorem r2417G153 : Budget r2417Packed 2417 r2417Den 2448 16 32 := by decide +kernel
private theorem r2417G154 : Budget r2417Packed 2417 r2417Den 2464 16 26 := by decide +kernel
private theorem r2417G155 : Budget r2417Packed 2417 r2417Den 2480 16 11 := by decide +kernel
private theorem r2417G156 : Budget r2417Packed 2417 r2417Den 2496 16 24 := by decide +kernel
private theorem r2417G157 : Budget r2417Packed 2417 r2417Den 2512 16 29 := by decide +kernel
private theorem r2417G158 : Budget r2417Packed 2417 r2417Den 2528 16 24 := by decide +kernel
private theorem r2417G159 : Budget r2417Packed 2417 r2417Den 2544 16 51 := by decide +kernel
private theorem r2417G160 : Budget r2417Packed 2417 r2417Den 2560 16 68 := by decide +kernel
private theorem r2417G161 : Budget r2417Packed 2417 r2417Den 2576 16 92 := by decide +kernel
private theorem r2417G162 : Budget r2417Packed 2417 r2417Den 2592 16 82 := by decide +kernel
private theorem r2417G163 : Budget r2417Packed 2417 r2417Den 2608 16 103 := by decide +kernel
private theorem r2417G164 : Budget r2417Packed 2417 r2417Den 2624 16 106 := by decide +kernel
private theorem r2417G165 : Budget r2417Packed 2417 r2417Den 2640 16 224 := by decide +kernel
private theorem r2417G166 : Budget r2417Packed 2417 r2417Den 2656 16 299 := by decide +kernel
private theorem r2417G167 : Budget r2417Packed 2417 r2417Den 2672 16 302 := by decide +kernel
private theorem r2417G168 : Budget r2417Packed 2417 r2417Den 2688 16 7 := by decide +kernel
private theorem r2417G169 : Budget r2417Packed 2417 r2417Den 2704 4 0 := by decide +kernel
private theorem r2417S2304N32 : Budget r2417Packed 2417 r2417Den 2304 32 2 := @join r2417Packed 2417 r2417Den 2304 16 16 1 1 r2417G144 r2417G145
private theorem r2417S2336N32 : Budget r2417Packed 2417 r2417Den 2336 32 2 := @join r2417Packed 2417 r2417Den 2336 16 16 1 1 r2417G146 r2417G147
private theorem r2417S2368N32 : Budget r2417Packed 2417 r2417Den 2368 32 73 := @join r2417Packed 2417 r2417Den 2368 16 16 2 71 r2417G148 r2417G149
private theorem r2417S2400N32 : Budget r2417Packed 2417 r2417Den 2400 32 80 := @join r2417Packed 2417 r2417Den 2400 16 16 34 46 r2417G150 r2417G151
private theorem r2417S2432N32 : Budget r2417Packed 2417 r2417Den 2432 32 64 := @join r2417Packed 2417 r2417Den 2432 16 16 32 32 r2417G152 r2417G153
private theorem r2417S2464N32 : Budget r2417Packed 2417 r2417Den 2464 32 37 := @join r2417Packed 2417 r2417Den 2464 16 16 26 11 r2417G154 r2417G155
private theorem r2417S2496N32 : Budget r2417Packed 2417 r2417Den 2496 32 53 := @join r2417Packed 2417 r2417Den 2496 16 16 24 29 r2417G156 r2417G157
private theorem r2417S2528N32 : Budget r2417Packed 2417 r2417Den 2528 32 75 := @join r2417Packed 2417 r2417Den 2528 16 16 24 51 r2417G158 r2417G159
private theorem r2417S2560N32 : Budget r2417Packed 2417 r2417Den 2560 32 160 := @join r2417Packed 2417 r2417Den 2560 16 16 68 92 r2417G160 r2417G161
private theorem r2417S2592N32 : Budget r2417Packed 2417 r2417Den 2592 32 185 := @join r2417Packed 2417 r2417Den 2592 16 16 82 103 r2417G162 r2417G163
private theorem r2417S2624N32 : Budget r2417Packed 2417 r2417Den 2624 32 330 := @join r2417Packed 2417 r2417Den 2624 16 16 106 224 r2417G164 r2417G165
private theorem r2417S2656N32 : Budget r2417Packed 2417 r2417Den 2656 32 601 := @join r2417Packed 2417 r2417Den 2656 16 16 299 302 r2417G166 r2417G167
private theorem r2417S2688N20 : Budget r2417Packed 2417 r2417Den 2688 20 7 := @join r2417Packed 2417 r2417Den 2688 16 4 7 0 r2417G168 r2417G169
private theorem r2417S2304N64 : Budget r2417Packed 2417 r2417Den 2304 64 4 := @join r2417Packed 2417 r2417Den 2304 32 32 2 2 r2417S2304N32 r2417S2336N32
private theorem r2417S2368N64 : Budget r2417Packed 2417 r2417Den 2368 64 153 := @join r2417Packed 2417 r2417Den 2368 32 32 73 80 r2417S2368N32 r2417S2400N32
private theorem r2417S2432N64 : Budget r2417Packed 2417 r2417Den 2432 64 101 := @join r2417Packed 2417 r2417Den 2432 32 32 64 37 r2417S2432N32 r2417S2464N32
private theorem r2417S2496N64 : Budget r2417Packed 2417 r2417Den 2496 64 128 := @join r2417Packed 2417 r2417Den 2496 32 32 53 75 r2417S2496N32 r2417S2528N32
private theorem r2417S2560N64 : Budget r2417Packed 2417 r2417Den 2560 64 345 := @join r2417Packed 2417 r2417Den 2560 32 32 160 185 r2417S2560N32 r2417S2592N32
private theorem r2417S2624N64 : Budget r2417Packed 2417 r2417Den 2624 64 931 := @join r2417Packed 2417 r2417Den 2624 32 32 330 601 r2417S2624N32 r2417S2656N32
private theorem r2417S2304N128 : Budget r2417Packed 2417 r2417Den 2304 128 157 := @join r2417Packed 2417 r2417Den 2304 64 64 4 153 r2417S2304N64 r2417S2368N64
private theorem r2417S2432N128 : Budget r2417Packed 2417 r2417Den 2432 128 229 := @join r2417Packed 2417 r2417Den 2432 64 64 101 128 r2417S2432N64 r2417S2496N64
private theorem r2417S2560N128 : Budget r2417Packed 2417 r2417Den 2560 128 1276 := @join r2417Packed 2417 r2417Den 2560 64 64 345 931 r2417S2560N64 r2417S2624N64
private theorem r2417S2304N256 : Budget r2417Packed 2417 r2417Den 2304 256 386 := @join r2417Packed 2417 r2417Den 2304 128 128 157 229 r2417S2304N128 r2417S2432N128
private theorem r2417S2560N148 : Budget r2417Packed 2417 r2417Den 2560 148 1283 := @join r2417Packed 2417 r2417Den 2560 128 20 1276 7 r2417S2560N128 r2417S2688N20
private theorem r2417S2304N404 : Budget r2417Packed 2417 r2417Den 2304 404 1669 := @join r2417Packed 2417 r2417Den 2304 256 148 386 1283 r2417S2304N256 r2417S2560N148
theorem r2417Part3 : Budget r2417Packed 2417 r2417Den 2304 404 1669 := r2417S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
