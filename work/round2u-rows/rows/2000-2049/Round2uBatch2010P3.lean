import Round2uBatch2010Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2010G144 : Budget r2010Packed 2010 r2010Den 2304 16 2 := by decide +kernel
private theorem r2010G145 : Budget r2010Packed 2010 r2010Den 2320 16 1 := by decide +kernel
private theorem r2010G146 : Budget r2010Packed 2010 r2010Den 2336 16 1 := by decide +kernel
private theorem r2010G147 : Budget r2010Packed 2010 r2010Den 2352 16 1 := by decide +kernel
private theorem r2010G148 : Budget r2010Packed 2010 r2010Den 2368 16 1 := by decide +kernel
private theorem r2010G149 : Budget r2010Packed 2010 r2010Den 2384 16 1 := by decide +kernel
private theorem r2010G150 : Budget r2010Packed 2010 r2010Den 2400 16 1 := by decide +kernel
private theorem r2010G151 : Budget r2010Packed 2010 r2010Den 2416 16 1 := by decide +kernel
private theorem r2010G152 : Budget r2010Packed 2010 r2010Den 2432 16 1 := by decide +kernel
private theorem r2010G153 : Budget r2010Packed 2010 r2010Den 2448 16 1 := by decide +kernel
private theorem r2010G154 : Budget r2010Packed 2010 r2010Den 2464 16 1 := by decide +kernel
private theorem r2010G155 : Budget r2010Packed 2010 r2010Den 2480 16 1 := by decide +kernel
private theorem r2010G156 : Budget r2010Packed 2010 r2010Den 2496 16 1 := by decide +kernel
private theorem r2010G157 : Budget r2010Packed 2010 r2010Den 2512 16 1 := by decide +kernel
private theorem r2010G158 : Budget r2010Packed 2010 r2010Den 2528 16 1 := by decide +kernel
private theorem r2010G159 : Budget r2010Packed 2010 r2010Den 2544 16 1 := by decide +kernel
private theorem r2010G160 : Budget r2010Packed 2010 r2010Den 2560 16 1 := by decide +kernel
private theorem r2010G161 : Budget r2010Packed 2010 r2010Den 2576 16 1 := by decide +kernel
private theorem r2010G162 : Budget r2010Packed 2010 r2010Den 2592 16 1 := by decide +kernel
private theorem r2010G163 : Budget r2010Packed 2010 r2010Den 2608 16 1 := by decide +kernel
private theorem r2010G164 : Budget r2010Packed 2010 r2010Den 2624 16 1 := by decide +kernel
private theorem r2010G165 : Budget r2010Packed 2010 r2010Den 2640 16 1 := by decide +kernel
private theorem r2010G166 : Budget r2010Packed 2010 r2010Den 2656 16 1 := by decide +kernel
private theorem r2010G167 : Budget r2010Packed 2010 r2010Den 2672 16 1 := by decide +kernel
private theorem r2010G168 : Budget r2010Packed 2010 r2010Den 2688 16 1 := by decide +kernel
private theorem r2010G169 : Budget r2010Packed 2010 r2010Den 2704 4 0 := by decide +kernel
private theorem r2010S2304N32 : Budget r2010Packed 2010 r2010Den 2304 32 3 := @join r2010Packed 2010 r2010Den 2304 16 16 2 1 r2010G144 r2010G145
private theorem r2010S2336N32 : Budget r2010Packed 2010 r2010Den 2336 32 2 := @join r2010Packed 2010 r2010Den 2336 16 16 1 1 r2010G146 r2010G147
private theorem r2010S2368N32 : Budget r2010Packed 2010 r2010Den 2368 32 2 := @join r2010Packed 2010 r2010Den 2368 16 16 1 1 r2010G148 r2010G149
private theorem r2010S2400N32 : Budget r2010Packed 2010 r2010Den 2400 32 2 := @join r2010Packed 2010 r2010Den 2400 16 16 1 1 r2010G150 r2010G151
private theorem r2010S2432N32 : Budget r2010Packed 2010 r2010Den 2432 32 2 := @join r2010Packed 2010 r2010Den 2432 16 16 1 1 r2010G152 r2010G153
private theorem r2010S2464N32 : Budget r2010Packed 2010 r2010Den 2464 32 2 := @join r2010Packed 2010 r2010Den 2464 16 16 1 1 r2010G154 r2010G155
private theorem r2010S2496N32 : Budget r2010Packed 2010 r2010Den 2496 32 2 := @join r2010Packed 2010 r2010Den 2496 16 16 1 1 r2010G156 r2010G157
private theorem r2010S2528N32 : Budget r2010Packed 2010 r2010Den 2528 32 2 := @join r2010Packed 2010 r2010Den 2528 16 16 1 1 r2010G158 r2010G159
private theorem r2010S2560N32 : Budget r2010Packed 2010 r2010Den 2560 32 2 := @join r2010Packed 2010 r2010Den 2560 16 16 1 1 r2010G160 r2010G161
private theorem r2010S2592N32 : Budget r2010Packed 2010 r2010Den 2592 32 2 := @join r2010Packed 2010 r2010Den 2592 16 16 1 1 r2010G162 r2010G163
private theorem r2010S2624N32 : Budget r2010Packed 2010 r2010Den 2624 32 2 := @join r2010Packed 2010 r2010Den 2624 16 16 1 1 r2010G164 r2010G165
private theorem r2010S2656N32 : Budget r2010Packed 2010 r2010Den 2656 32 2 := @join r2010Packed 2010 r2010Den 2656 16 16 1 1 r2010G166 r2010G167
private theorem r2010S2688N20 : Budget r2010Packed 2010 r2010Den 2688 20 1 := @join r2010Packed 2010 r2010Den 2688 16 4 1 0 r2010G168 r2010G169
private theorem r2010S2304N64 : Budget r2010Packed 2010 r2010Den 2304 64 5 := @join r2010Packed 2010 r2010Den 2304 32 32 3 2 r2010S2304N32 r2010S2336N32
private theorem r2010S2368N64 : Budget r2010Packed 2010 r2010Den 2368 64 4 := @join r2010Packed 2010 r2010Den 2368 32 32 2 2 r2010S2368N32 r2010S2400N32
private theorem r2010S2432N64 : Budget r2010Packed 2010 r2010Den 2432 64 4 := @join r2010Packed 2010 r2010Den 2432 32 32 2 2 r2010S2432N32 r2010S2464N32
private theorem r2010S2496N64 : Budget r2010Packed 2010 r2010Den 2496 64 4 := @join r2010Packed 2010 r2010Den 2496 32 32 2 2 r2010S2496N32 r2010S2528N32
private theorem r2010S2560N64 : Budget r2010Packed 2010 r2010Den 2560 64 4 := @join r2010Packed 2010 r2010Den 2560 32 32 2 2 r2010S2560N32 r2010S2592N32
private theorem r2010S2624N64 : Budget r2010Packed 2010 r2010Den 2624 64 4 := @join r2010Packed 2010 r2010Den 2624 32 32 2 2 r2010S2624N32 r2010S2656N32
private theorem r2010S2304N128 : Budget r2010Packed 2010 r2010Den 2304 128 9 := @join r2010Packed 2010 r2010Den 2304 64 64 5 4 r2010S2304N64 r2010S2368N64
private theorem r2010S2432N128 : Budget r2010Packed 2010 r2010Den 2432 128 8 := @join r2010Packed 2010 r2010Den 2432 64 64 4 4 r2010S2432N64 r2010S2496N64
private theorem r2010S2560N128 : Budget r2010Packed 2010 r2010Den 2560 128 8 := @join r2010Packed 2010 r2010Den 2560 64 64 4 4 r2010S2560N64 r2010S2624N64
private theorem r2010S2304N256 : Budget r2010Packed 2010 r2010Den 2304 256 17 := @join r2010Packed 2010 r2010Den 2304 128 128 9 8 r2010S2304N128 r2010S2432N128
private theorem r2010S2560N148 : Budget r2010Packed 2010 r2010Den 2560 148 9 := @join r2010Packed 2010 r2010Den 2560 128 20 8 1 r2010S2560N128 r2010S2688N20
private theorem r2010S2304N404 : Budget r2010Packed 2010 r2010Den 2304 404 26 := @join r2010Packed 2010 r2010Den 2304 256 148 17 9 r2010S2304N256 r2010S2560N148
theorem r2010Part3 : Budget r2010Packed 2010 r2010Den 2304 404 26 := r2010S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
